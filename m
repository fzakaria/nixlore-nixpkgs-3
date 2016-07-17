From: "Igor Sharonov" <igor.sharonov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xl2tpd: add up/down scripts for xl2tpd
Date: Sun, 17 Jul 2016 13:20:44 +0000
Message-ID: <17037.patch.2fe63ec306f1@nixpkgs.nixlore.dev>
In-Reply-To: <17037@nixpkgs.nixlore.dev>
References: <17037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17037/commits/2fe63ec306f1393b16a26934395999ecc440cc5d
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xl2tpd.nix | 49 +++++++++++++++++++-
 pkgs/build-support/libredirect/libredirect.c |  7 +++
 2 files changed, 55 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/xl2tpd.nix b/nixos/modules/services/networking/xl2tpd.nix
index 5e006c13f0d0..5aa99a797b01 100644
--- a/nixos/modules/services/networking/xl2tpd.nix
+++ b/nixos/modules/services/networking/xl2tpd.nix
@@ -34,6 +34,31 @@ with lib;
           ms-dns 8.8.4.4
         '';
       };
+
+      up = mkOption {
+        type        = types.lines;
+        description = "Contents of up script.";
+        default     = "";
+        example     = literalExample ''
+          ''${pkgs.nettools}/bin/route add -net 192.168.1.0 netmask 255.255.255.0 gw 192.168.100.1 dev ppp0
+          ''${pkgs.coreutils}/bin/cat /etc/xl2tpd/ppp/resolv.conf | ''${pkgs.openresolv}/sbin/resolvconf -m 0 -a ppp0
+        '';
+      };
+
+      down = mkOption {
+        type        = types.lines;
+        description = "Contents of down script.";
+        default     = "";
+        example     = literalExample ''
+          ''${pkgs.openresolv}/sbin/resolvconf -d ppp0
+        '';
+      };
+
+      autoStart = mkOption {
+        type        = types.bool;
+        description = "Whether launch xl2tpd automatically.";
+        default     = false;
+      };
     };
   };
 
@@ -97,11 +122,15 @@ with lib;
             --set NIX_REDIRECTS "${pkgs.ppp}/sbin/pppd=$out/bin/pppd"
         '';
       };
+
+      path = (getAttr "xl2tpd" config.systemd.services).path;
+
     in {
       description = "xl2tpd server";
 
       requires = [ "network-online.target" ];
-      wantedBy = [ "multi-user.target" ];
+      after = [ "network-interfaces.target" ];
+      wantedBy = optional cfg.autoStart "multi-user.target";
 
       preStart = ''
         mkdir -p -m 700 /etc/xl2tpd
@@ -124,6 +153,20 @@ with lib;
         chown root.root l2tp-secrets
         chmod 600 l2tp-secrets
 
+        cat > ppp/ip-up << EOF
+        #!/bin/sh
+        export PATH=${path}
+        ${cfg.up}
+        EOF
+
+        cat > ppp/ip-down << EOF
+        #!/bin/sh
+        export PATH=${path}
+        ${cfg.down}
+        EOF
+
+        chmod 700 ppp/ip-up ppp/ip-down
+
         popd > /dev/null
 
         mkdir -p /run/xl2tpd
@@ -131,6 +174,10 @@ with lib;
         chmod 700       /run/xl2tpd
       '';
 
+      postStop = ''
+        ${pkgs.psmisc}/bin/killall pppd
+      '';
+
       serviceConfig = {
         ExecStart = "${xl2tpd-ppp-wrapped}/bin/xl2tpd -D -c ${xl2tpd-conf} -s /etc/xl2tpd/l2tp-secrets -p /run/xl2tpd/pid -C /run/xl2tpd/control";
         KillMode  = "process";
diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
index ed0d5b0043d5..029a45a3fd23 100644
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -144,3 +144,10 @@ int execv(const char *path, char *const argv[])
     char buf[PATH_MAX];
     return execv_real(rewrite(path, buf), argv);
 }
+
+int execve(const char *path, char *const argv[], char *const envp[])
+{
+    int (*execve_real) (const char *path, char *const argv[], char *const envp[]) = dlsym(RTLD_NEXT, "execve");
+    char buf[PATH_MAX];
+    return execve_real(rewrite(path, buf), argv, envp);
+}
