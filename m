From: "Bartel Sielski" <bartel.sielski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/powerdns: Use upstream systemd service file
Date: Thu, 28 Nov 2019 20:02:53 +0000
Message-ID: <74525.patch.4e1a53a8d475@nixpkgs.nixlore.dev>
In-Reply-To: <74525@nixpkgs.nixlore.dev>
References: <74525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74525/commits/4e1a53a8d475d97f45410d873a3972787666bc47
X-GitHub-Login: bartelsielski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

powerdns no longer runs inside a chrooted environment. This seems to be
against the policy of the upstream developers [1].

[1] https://github.com/PowerDNS/pdns/issues/4179#issuecomment-436156685
---
 nixos/doc/manual/release-notes/rl-2009.xml    |  5 +++
 .../modules/services/networking/powerdns.nix  | 33 +++++++------------
 pkgs/servers/dns/powerdns/default.nix         |  5 +--
 3 files changed, 19 insertions(+), 24 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index a0a0b2cb40e4..f0836342de94 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -495,6 +495,11 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
      In the <literal>resilio</literal> module, <xref linkend="opt-services.resilio.httpListenAddr"/> has been changed to listen to <literal>[::1]</literal> instead of <literal>0.0.0.0</literal>.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     powerdns no longer runs in a chrooted environment. Make sure file paths used in <link>opt-services.powerdns.extraConfig</link> are updated.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
index ba05e15389f6..c39380e682e9 100644
--- a/nixos/modules/services/networking/powerdns.nix
+++ b/nixos/modules/services/networking/powerdns.nix
@@ -14,35 +14,24 @@ in {
         type = types.lines;
         default = "launch=bind";
         description = ''
-          Extra lines to be added verbatim to pdns.conf.
-          Powerdns will chroot to /var/lib/powerdns.
-          So any file, powerdns is supposed to be read,
-          should be in /var/lib/powerdns and needs to specified
-          relative to the chroot.
+          Extra lines to be added verbatim to the config file.
         '';
       };
     };
   };
 
   config = mkIf config.services.powerdns.enable {
-    systemd.services.pdns = {
-      unitConfig.Documentation = "man:pdns_server(1) man:pdns_control(1)";
-      description = "Powerdns name server";
-      wantedBy = [ "multi-user.target" ];
-      after = ["network.target" "mysql.service" "postgresql.service" "openldap.service"];
+    systemd = {
+      packages = [ pkgs.powerdns ];
 
-      serviceConfig = {
-        Restart="on-failure";
-        RestartSec="1";
-        StartLimitInterval="0";
-        PrivateDevices=true;
-        CapabilityBoundingSet="CAP_CHOWN CAP_NET_BIND_SERVICE CAP_SETGID CAP_SETUID CAP_SYS_CHROOT";
-        NoNewPrivileges=true;
-        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /var/lib/powerdns";
-        ExecStart = "${pkgs.powerdns}/bin/pdns_server --setuid=nobody --setgid=nogroup --chroot=/var/lib/powerdns --socket-dir=/ --daemon=no --guardian=no --disable-syslog --write-pid=no --config-dir=${configDir}";
-        ProtectSystem="full";
-        ProtectHome=true;
-        RestrictAddressFamilies="AF_UNIX AF_INET AF_INET6";
+      services.pdns = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart = [
+            ""
+            "${pkgs.powerdns}/bin/pdns_server --guardian=no --daemon=no --disable-syslog --log-timestamp=no --write-pid=no --config-dir=${configDir}"
+          ];
+        };
       };
     };
   };
diff --git a/pkgs/servers/dns/powerdns/default.nix b/pkgs/servers/dns/powerdns/default.nix
index b1eae68b891b..d333651cb031 100644
--- a/pkgs/servers/dns/powerdns/default.nix
+++ b/pkgs/servers/dns/powerdns/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, pkgconfig
 , boost, libyamlcpp, libsodium, sqlite, protobuf, botan2, openssl
 , mysql57, postgresql, lua, openldap, geoip, curl, opendbx, unixODBC
+, systemd, withSystemd ? stdenv.isLinux
 }:
 
 stdenv.mkDerivation rec {
@@ -16,14 +17,14 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boost mysql57.connector-c postgresql lua openldap sqlite protobuf geoip
     libyamlcpp libsodium curl opendbx unixODBC botan2 openssl
-  ];
+  ] ++ stdenv.lib.optional withSystemd systemd;
 
   # nix destroy with-modules arguments, when using configureFlags
   preConfigure = ''
     configureFlagsArray=(
       "--with-modules=bind gmysql geoip godbc gpgsql gsqlite3 ldap lua mydns opendbx pipe random remote"
       --with-sqlite3
-      --with-socketdir=/var/lib/powerdns
+      --with-socketdir=/run/pdns
       --with-libcrypto=${openssl.dev}
       --enable-libsodium
       --enable-botan
