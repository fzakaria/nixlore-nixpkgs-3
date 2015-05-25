From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild: add action build-ova
Date: Mon, 25 May 2015 10:16:40 +0000
Message-ID: <7985.patch.1210142c2cd6@nixpkgs.nixlore.dev>
In-Reply-To: <7985@nixpkgs.nixlore.dev>
References: <7985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7985/commits/1210142c2cd6bead93e9d6784fbdf3b44949857d
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/default.nix                              | 10 ++++++++++
 nixos/doc/manual/man-nixos-rebuild.xml         |  9 +++++++++
 nixos/modules/installer/tools/nixos-rebuild.sh |  5 ++++-
 3 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/default.nix b/nixos/default.nix
index 5d69b79e13a6..0311e846b8d7 100644
--- a/nixos/default.nix
+++ b/nixos/default.nix
@@ -27,6 +27,14 @@ let
       ];
   }).config;
 
+  ovaConfig = (import lib/eval-config.nix {
+      inherit system;
+      modules = 
+        [ configuration
+          ./modules/virtualisation/virtualbox-image.nix
+        ];
+  }).config;
+
 in
 
 {
@@ -34,6 +42,8 @@ in
 
   system = eval.config.system.build.toplevel;
 
+  ova = ovaConfig.system.build.virtualBoxOVA;
+
   vm = vmConfig.system.build.vm;
 
   vmWithBootLoader = vmWithBootLoaderConfig.system.build.vm;
diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index 26d3ed00eb26..1bfd664c6ed2 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -24,6 +24,7 @@
       <arg choice='plain'><option>build</option></arg>
       <arg choice='plain'><option>dry-build</option></arg>
       <arg choice='plain'><option>dry-activate</option></arg>
+      <arg choice='plain'><option>build-ova</option></arg>
       <arg choice='plain'><option>build-vm</option></arg>
       <arg choice='plain'><option>build-vm-with-bootloader</option></arg>
     </group>
@@ -141,6 +142,14 @@ $ nix-build /path/to/nixpkgs/nixos -A system
     </listitem>
   </varlistentry>
 
+  <varlistentry>
+    <term><option>build-ova</option></term>
+    <listitem>
+      <para>Like <option>build-vm</option> but builds a OVA that can be 
+        imported at other hosts.</para>
+    </listitem>
+  </varlistentry>
+
   <varlistentry>
     <term><option>build-vm</option></term>
     <listitem>
diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
index 523f06f3d2e3..2a73687d99ad 100644
--- a/nixos/modules/installer/tools/nixos-rebuild.sh
+++ b/nixos/modules/installer/tools/nixos-rebuild.sh
@@ -26,7 +26,7 @@ while [ "$#" -gt 0 ]; do
       --help)
         showSyntax
         ;;
-      switch|boot|test|build|dry-build|dry-run|dry-activate|build-vm|build-vm-with-bootloader)
+      switch|boot|test|build|dry-build|dry-run|dry-activate|build-ova|build-vm|build-vm-with-bootloader)
         if [ "$i" = dry-run ]; then i=dry-build; fi
         action="$i"
         ;;
@@ -209,6 +209,9 @@ if [ -z "$rollback" ]; then
     elif [ "$action" = test -o "$action" = build -o "$action" = dry-build -o "$action" = dry-activate ]; then
         nix-build '<nixpkgs/nixos>' -A system -k "${extraBuildFlags[@]}" > /dev/null
         pathToConfig=./result
+    elif [ "$action" = build-ova ]; then
+        nix-build '<nixpkgs/nixos>' -A ova -k "${extraBuildFlags[@]}" > /dev/null
+        pathToConfig=./result
     elif [ "$action" = build-vm ]; then
         nix-build '<nixpkgs/nixos>' -A vm -k "${extraBuildFlags[@]}" > /dev/null
         pathToConfig=./result
