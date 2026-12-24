From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nixos/dbus: add check for invalid configuration
Date: Thu, 24 Dec 2026 09:06:33 +0000
Message-ID: <606823.patch.d41c43b01de1@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/d41c43b01de14fc37b2b6ea68914d34c69aa2ab1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090633.r-Scm79CMRtsf7HnKdOSG_HXhmjsSqAm3-G8aWsaTK8@z>

---
 doc/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/services/system/dbus.nix | 41 ++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bc2195741435..447311caf56a 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -124,6 +124,8 @@
 
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
+- `services.dbus.packages` now checks for invalid XML configurations. This check can be disabled using `services.dbus.enableConfigCheck`.
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 - `renode-bin` and `renode-unstable-bin` have been removed. Use `renode` and `renode-unstable`, which are built from source and also support `aarch64-linux`. The old names are deprecated aliases.
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index 3e4b4ecd1530..d46f08a2f94f 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -59,6 +59,10 @@ in
         '';
       };
 
+      enableConfigCheck = lib.mkEnableOption "checking the config during build time" // {
+        default = true;
+      };
+
       dbusPackage = lib.mkPackageOption pkgs "dbus" { };
 
       brokerPackage = lib.mkPackageOption pkgs "dbus-broker" { };
@@ -153,6 +157,43 @@ in
       systemd.user.sockets.dbus.wantedBy = [
         "sockets.target"
       ];
+
+      # ensure that all the imported dbus configurations are at least valid XML
+      system.checks = lib.mkIf cfg.enableConfigCheck [
+        (pkgs.runCommand "check-dbus-config"
+          {
+            inherit (cfg) packages;
+            inherit configDir;
+            nativeBuildInputs = [ pkgs.libxml2 ];
+          }
+          ''
+            shopt -s nullglob
+
+            check_path () {
+              for path in "$1"/*.conf; do
+                xmllint --noout "$path" \
+                  || (echo "d-bus check failed due to invalid XML" && exit 1)
+              done
+            }
+
+            check_pkg () {
+              local pkg="$1"
+              check_path "$pkg/etc/dbus-1/system.d"
+              check_path "$pkg/share/dbus-1/system.d"
+              check_path "$pkg/etc/dbus-1/session.d"
+              check_path "$pkg/share/dbus-1/session.d"
+            }
+
+            for pkg in $packages; do
+              check_pkg "$pkg"
+            done
+
+            check_path "$configDir"
+
+            touch "$out"
+          ''
+        )
+      ];
     }
 
     (mkIf config.boot.initrd.systemd.dbus.enable {
