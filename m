From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: 26.10.2 -> 26.12.1
Date: Fri, 18 Dec 2026 15:14:31 +0000
Message-ID: <604254.patch.f868db3b4419@nixpkgs.nixlore.dev>
In-Reply-To: <604254@nixpkgs.nixlore.dev>
References: <604254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604254/commits/f868db3b4419cf267bd65ab55645d5e82eaa19d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/librenms/librenms/compare/26.10.2...26.12.1
(cherry picked from commit 6b49306fc93a7ddc58bd328140005e42575d1450)
---
 .../li/librenms/broken-binary-paths.diff      | 18 ---------
 pkgs/by-name/li/librenms/package.nix          | 40 ++++++++-----------
 2 files changed, 17 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/li/librenms/broken-binary-paths.diff

diff --git a/pkgs/by-name/li/librenms/broken-binary-paths.diff b/pkgs/by-name/li/librenms/broken-binary-paths.diff
deleted file mode 100644
index 62c312a34678..000000000000
--- a/pkgs/by-name/li/librenms/broken-binary-paths.diff
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/app/ConfigRepository.php b/app/ConfigRepository.php
-index 2d73cce81..b0110540b 100644
---- a/app/ConfigRepository.php
-+++ b/app/ConfigRepository.php
-@@ -444,13 +444,6 @@ class ConfigRepository
-             $this->persist('device_display_default', $display_value);
-         }
-
--        // make sure we have full path to binaries in case PATH isn't set
--        foreach (['fping', 'fping6', 'snmpgetnext', 'rrdtool', 'traceroute'] as $bin) {
--            if (! is_executable($this->get($bin))) {
--                $this->persistDefault($bin, $this->locateBinary($bin));
--            }
--        }
--
-         if (! $this->has('rrdtool_version')) {
-             $this->persist('rrdtool_version', (new Version($this))->rrdtool());
-         }
diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index 5130606a7096..658e51dd6d17 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -24,16 +24,16 @@ let
 in
 phpPackage.buildComposerProject2 rec {
   pname = "librenms";
-  version = "26.10.2";
+  version = "26.12.1";
 
   src = fetchFromGitHub {
     owner = "librenms";
     repo = "librenms";
     tag = version;
-    hash = "sha256-BoeNACFMgGWA3U92/JYh6Ni8RTe5M0Hz8ar7ui8R+x4=";
+    hash = "sha256-OTkJEHrvRmbhOtpXQLMqhBYyumw50qkK2DkuyaylkKU=";
   };
 
-  vendorHash = "sha256-7OfUySl2nOyKo5gEcMiLXXIiny7qs4wA4VhxWBwj0qM=";
+  vendorHash = "sha256-q4/pncXSDsWC6IF0XbBIGg7GNmuLoJ/cLltuloQ6Tws=";
 
   php = phpPackage;
 
@@ -67,26 +67,20 @@ phpPackage.buildComposerProject2 rec {
     mv $out/share/php/librenms/* $out
     rm -r $out/share
 
-    # This broken logic leads to bad settings being persisted in the database
-    patch -p1 -d $out -i ${./broken-binary-paths.diff}
-
-    substituteInPlace \
-      $out/resources/definitions/config_definitions.json \
-      --replace-fail '"default": "fping",' '"default": "/run/wrappers/bin/fping",' \
-      --replace-fail '"default": "fping6",' '"default": "/run/wrappers/bin/fping6",' \
-      --replace-fail '"default": "rrdtool",' '"default": "${rrdtool}/bin/rrdtool",' \
-      --replace-fail '"default": "snmpgetnext",' '"default": "${net-snmp}/bin/snmpgetnext",' \
-      --replace-fail '"default": "traceroute",' '"default": "/run/wrappers/bin/traceroute",' \
-      --replace-fail '"default": "/usr/bin/ipmitool",' '"default": "${ipmitool}/bin/ipmitool",' \
-      --replace-fail '"default": "/usr/bin/nfdump",' '"default": "${nfdump}/bin/nfdump",' \
-      --replace-fail '"default": "/usr/bin/snmpbulkwalk",' '"default": "${net-snmp}/bin/snmpbulkwalk",' \
-      --replace-fail '"default": "/usr/bin/snmpget",' '"default": "${net-snmp}/bin/snmpget",' \
-      --replace-fail '"default": "/usr/bin/snmptranslate",' '"default": "${net-snmp}/bin/snmptranslate",' \
-      --replace-fail '"default": "/usr/bin/snmptrap",' '"default": "${net-snmp}/bin/snmptrap",' \
-      --replace-fail '"default": "/usr/bin/snmpwalk",' '"default": "${net-snmp}/bin/snmpwalk",' \
-      --replace-fail '"default": "/usr/bin/virsh",' '"default": "${libvirt}/bin/virsh",' \
-      --replace-fail '"default": "/usr/lib/nagios/plugins",' '"default": "${monitoring-plugins}/bin",' \
-      --replace-fail '"default": "/usr/sbin/sendmail",' '"default": "${system-sendmail}/bin/sendmail",'
+    substituteInPlace $out/config/librenms.php \
+      --replace-fail "env('FPING_PATH')" '"/run/wrappers/bin/fping"' \
+      --replace-fail "env('IPMITOOL_PATH')" '"${ipmitool}/bin/ipmitool"' \
+      --replace-fail "env('NFDUMP_PATH')" '"${nfdump}/bin/nfdump"' \
+      --replace-fail "env('RRDTOOL_PATH')" '"${rrdtool}/bin/rrdtool"' \
+      --replace-fail "env('SENDMAIL_PATH')" '"${system-sendmail}/bin/sendmail"' \
+      --replace-fail "env('SNMPBULKWALK_PATH')" '"${net-snmp}/bin/snmpbulkwalk"' \
+      --replace-fail "env('SNMPGET_PATH')" '"${net-snmp}/bin/snmpget"' \
+      --replace-fail "env('SNMPGETNEXT_PATH')" '"${net-snmp}/bin/snmpgetnext"' \
+      --replace-fail "env('SNMPTRANSLATE_PATH')" '"${net-snmp}/bin/snmptranslate"' \
+      --replace-fail "env('SNMPTRAP_PATH')" '"${net-snmp}/bin/snmptrap"' \
+      --replace-fail "env('SNMPWALK_PATH')" '"${net-snmp}/bin/snmpwalk"' \
+      --replace-fail "env('TRACEROUTE_PATH')" '"/run/wrappers/bin/traceroute"' \
+      --replace-fail "env('VIRSH_PATH')" '"${libvirt}/bin/virsh"'
 
     if grep -q /usr/bin $out/resources/definitions/config_definitions.json; then
       echo "Please patch the extra /usr/bin paths found above!"
