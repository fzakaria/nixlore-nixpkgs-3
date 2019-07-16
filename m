From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/ldap: unify secrets handling
Date: Tue, 16 Jul 2019 21:22:14 +0000
Message-ID: <64951.patch.ff8bdef350d8@nixpkgs.nixlore.dev>
In-Reply-To: <64951@nixpkgs.nixlore.dev>
References: <64951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64951/commits/ff8bdef350d85afee787a6a179064d41e7eee6f6
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whether users.ldap.daemon.enable is true or false, there's a config file
which may need to have secrets added to it. So let's pick one way of
doing that and use it for both.

Any NixOS system which uses LDAP for user lookups needs to have nscd
enabled. That means that whether we're using the LDAP client daemon or
not, there's a single systemd service which depends on our LDAP config
file: either nslcd or nscd, respectively.

Previously this module used an activation snippet in the no-daemon case,
but we can extend the nscd service definition with an extra ExecStartPre
instead, much like the one which the daemon case already used. So
changing the secrets now only requires restarting the appropriate
daemon, rather than re-running the activation script.

The LDAP client daemon previously had restartTriggers set to a fixed
path, which meant it had no effect. restartTriggers only work if the
specified filename changes when the configuration has changed in a way
which requires a restart. This patch ensures that the ExecStartPre
directive changes if any part of the configuration changes, which is
sufficient to ensure that switch-to-configuration will restart the
daemon if and only if that's necessary.

The two cases ran with different privileges. With the daemon, the
secrets needed to be readable by the unprivileged nslcd user. Without
it, the secrets were read by root. This patch makes both cases run as
root (using systemd's "!" prefix on Exec* commands), then change the
generated file's ownership as necessary. So now the administrator can
have the secrets be owned by any user they want.

Both cases have hard-coded paths for their config files, in /etc, but we
can simply symlink those into /run if we have to attach secrets.
Previously this module either LD_PRELOADed a library to rewrite the
config file path, or overwrote the symlink which had been constructed by
system/etc/etc.nix. Neither option is necessary.

In both configurations, `mktemp` was used without arguments, which means
it placed the temporary config files in /tmp. In some configurations
that's a different filesystem than /etc, and it's almost certainly a
different filesystem than /run, so the subsequent `mv` commands involved
copying the file an extra time. Worse than being mildly inefficient, it
doesn't replace the destination atomically, so I can't easily convince
myself that there are no correctness or security bugs there. This patch
puts the temporary file in the same directory as the final config file,
so the final rename is atomic.

Tested with:
  nix-build nixos/release.nix -A tests.ldap.x86_64-linux
---
 nixos/modules/config/ldap.nix | 129 ++++++++++++++++++++--------------
 1 file changed, 76 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index 323498fe0e06..dbf251b5b823 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -7,48 +7,95 @@ let
 
   cfg = config.users.ldap;
 
+  # Generate a list of shell commands which emit config directives for the
+  # given secret. If `key` is set, then there should be a corresponding secret
+  # in `file`, which should be included in the config file as the value of the
+  # `option` setting. Otherwise this secret is not necessary, so this function
+  # returns an empty list.
+  secretFileFor = key: option: file: optional (key != "") ''
+    test -s ${escapeShellArg file} && echo "${option} $(cat ${escapeShellArg file})"
+  '';
+
   commonConfig = ''
     uri ${cfg.server}
     base ${cfg.base}
     timelimit ${toString cfg.timeLimit}
     bind_timelimit ${toString cfg.bind.timeLimit}
-    ${optionalString (cfg.bind.distinguishedName != "") ''
-      binddn ${cfg.bind.distinguishedName}
-    ''}
+    ${optionalString (cfg.bind.distinguishedName != "")
+      "binddn ${cfg.bind.distinguishedName}"}
   '';
 
+  commonSecrets = secretFileFor cfg.bind.distinguishedName "bindpw" cfg.bind.passwordFile;
+
   # Careful: OpenLDAP seems to be very picky about the indentation of
   # this file.  Directives HAVE to start in the first column!
   ldapConfig = {
     target = "ldap.conf";
-    source = writeText "ldap.conf" ''
+    text = ''
       bind_policy ${cfg.bind.policy}
-      ${optionalString cfg.useTLS ''
-        ssl start_tls
-      ''}
+      ${optionalString cfg.useTLS "ssl start_tls"}
       ${commonConfig}
       ${cfg.extraConfig}
     '';
+    secrets = commonSecrets;
+    secretPath = "/run/nscd/ldap.conf";
+    secretOwner = "nscd";
   };
 
-  nslcdConfig = writeText "nslcd.conf" ''
-    uid nslcd
-    gid nslcd
-    ${optionalString (cfg.daemon.rootpwmoddn != "")
-      "rootpwmoddn ${cfg.daemon.rootpwmoddn}" }
-    ${commonConfig}
-    ${cfg.daemon.extraConfig}
-  '';
+  nslcdConfig = {
+    target = "nslcd.conf";
+    text = ''
+      uid nslcd
+      gid nslcd
+      ${optionalString (cfg.daemon.rootpwmoddn != "")
+        "rootpwmoddn ${cfg.daemon.rootpwmoddn}"}
+      ${commonConfig}
+      ${cfg.daemon.extraConfig}
+    '';
+    secrets = commonSecrets ++
+      secretFileFor cfg.daemon.rootpwmoddn "rootpwmodpw" cfg.daemon.rootpwmodpwFile;
+    secretPath = "/run/nslcd/nslcd.conf";
+    secretOwner = "nslcd";
+  };
 
-  # nslcd normally reads configuration from /etc/nslcd.conf.
-  # this file might contain secrets. We append those at runtime,
-  # so redirect its location to something more temporary.
-  nslcdWrapped = runCommandNoCC "nslcd-wrapped" { nativeBuildInputs = [ makeWrapper ]; } ''
-    mkdir -p $out/bin
-    makeWrapper ${nss_pam_ldapd}/sbin/nslcd $out/bin/nslcd \
-      --set LD_PRELOAD    "${pkgs.libredirect}/lib/libredirect.so" \
-      --set NIX_REDIRECTS "/etc/nslcd.conf=/run/nslcd/nslcd.conf"
-  '';
+  # Set up a symlink in /etc to the right configuration file. If the config has
+  # no use for secrets, then it will be a symlink to a file in the Nix store;
+  # otherwise it's a symlink to a file which mkConfigScript is responsible for
+  # creating.
+  mkEtc = thisConfig: { ${thisConfig.target} =
+    if thisConfig.secrets == []
+    then { inherit (thisConfig) text; }
+    else {
+      source = thisConfig.secretPath;
+      mode = "direct-symlink";
+    };
+  };
+
+  # Construct a list of commands, suitable for serviceConfig.ExecStartPre,
+  # which will arrange that thisConfig.target includes any secrets it needs. If
+  # the config has no use for secrets, this will be an empty list. Otherwise
+  # the returned command will start with "!", which tells systemd to run this
+  # command as root even if the service is configured to run as a different
+  # user.
+  mkConfigScript = thisConfig: optional (thisConfig.secrets != []) "!${
+    let baseconf = writeText (baseNameOf thisConfig.target) thisConfig.text;
+    in writeScript "${baseNameOf thisConfig.target}-append-secrets" ''
+      #!${pkgs.runtimeShell} -e
+      umask 0377
+      secrets=$(mktemp ${escapeShellArg thisConfig.secretPath}.XXXXXXXXXX)
+      {
+        ${concatStringsSep "  " thisConfig.secrets}
+      } > "$secrets"
+      if test -s "$secrets"; then
+        cat ${baseconf} >> "$secrets"
+        mv -fT "$secrets" ${escapeShellArg thisConfig.secretPath}
+        chown ${thisConfig.secretOwner} ${escapeShellArg thisConfig.secretPath}
+      else
+        rm -f "$secrets"
+        ln -sfn ${baseconf} ${escapeShellArg thisConfig.secretPath}
+      fi
+    ''
+  }";
 
 in
 
@@ -234,20 +281,8 @@ in
 
   (mkIf (!cfg.daemon.enable) {
     system.nssModules = [ nss_ldap ];
-
-    environment.etc = ldapConfig;
-
-    system.activationScripts = {
-      ldap = stringAfter [ "etc" "groups" "users" ] ''
-        if test -f "${cfg.bind.passwordFile}" ; then
-          umask 0077
-          conf="$(mktemp)"
-          printf 'bindpw %s\n' "$(cat ${cfg.bind.passwordFile})" |
-          cat ${ldapConfig.source} - >"$conf"
-          mv -fT "$conf" /etc/ldap.conf
-        fi
-      '';
-    };
+    environment.etc = mkEtc ldapConfig;
+    systemd.services.nscd.serviceConfig.ExecStartPre = mkConfigScript ldapConfig;
   })
 
   (mkIf cfg.daemon.enable {
@@ -265,26 +300,14 @@ in
       };
     };
 
+    environment.etc = mkEtc nslcdConfig;
     systemd.services = {
       nslcd = {
         wantedBy = [ "multi-user.target" ];
 
-        preStart = ''
-          umask 0077
-          conf="$(mktemp)"
-          {
-            cat ${nslcdConfig}
-            test -z '${cfg.bind.distinguishedName}' -o ! -f '${cfg.bind.passwordFile}' ||
-            printf 'bindpw %s\n' "$(cat '${cfg.bind.passwordFile}')"
-            test -z '${cfg.daemon.rootpwmoddn}' -o ! -f '${cfg.daemon.rootpwmodpwFile}' ||
-            printf 'rootpwmodpw %s\n' "$(cat '${cfg.daemon.rootpwmodpwFile}')"
-          } >"$conf"
-          mv -fT "$conf" /run/nslcd/nslcd.conf
-        '';
-        restartTriggers = [ "/run/nslcd/nslcd.conf" ];
-
         serviceConfig = {
-          ExecStart = "${nslcdWrapped}/bin/nslcd";
+          ExecStartPre = mkConfigScript nslcdConfig;
+          ExecStart = "${nss_pam_ldapd}/sbin/nslcd";
           Type = "forking";
           Restart = "always";
           User = "nslcd";
