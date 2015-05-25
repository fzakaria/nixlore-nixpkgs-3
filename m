From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild: add option --configuration
Date: Mon, 25 May 2015 10:16:39 +0000
Message-ID: <7985.patch.6acad921abb6@nixpkgs.nixlore.dev>
In-Reply-To: <7985@nixpkgs.nixlore.dev>
References: <7985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7985/commits/6acad921abb6687e8c8cfccaa460e3db81157509
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a shortcut for  specifying path to <nixos-config>,
shorthands --config, and -c are also availible.
---
 nixos/doc/manual/man-nixos-rebuild.xml         | 18 ++++++++++++++++++
 nixos/modules/installer/tools/nixos-rebuild.sh |  4 ++++
 2 files changed, 22 insertions(+)

diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index c529737c3bf3..26d3ed00eb26 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -28,6 +28,13 @@
       <arg choice='plain'><option>build-vm-with-bootloader</option></arg>
     </group>
     <sbr />
+    <arg>
+      <group choice='opt'>
+        <arg choice='plain'><option>--configuration</option></arg>
+        <arg choice='plain'><option>-c</option></arg>
+      </group>
+      <replaceable>path</replaceable>
+    </arg>
     <arg><option>--upgrade</option></arg>
     <arg><option>--install-grub</option></arg>
     <arg><option>--no-build-nix</option></arg>
@@ -203,6 +210,17 @@ $ ./result/bin/run-*-vm
 
 <variablelist>
 
+  <varlistentry>
+    <term><option>--configuration</option></term>
+    <term><option>-c</option></term>
+    <listitem>
+      <para>Specifies path to configuration. This is a shortcut for setting -I
+        nixos-config=<replaceable>path</replaceable> or specifying a
+        NIXOS_CONFIG variable.
+      </para>
+    </listitem>
+  </varlistentry>
+
   <varlistentry>
     <term><option>--upgrade</option></term>
     <listitem>
diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
index ccafa30856c5..523f06f3d2e3 100644
--- a/nixos/modules/installer/tools/nixos-rebuild.sh
+++ b/nixos/modules/installer/tools/nixos-rebuild.sh
@@ -30,6 +30,10 @@ while [ "$#" -gt 0 ]; do
         if [ "$i" = dry-run ]; then i=dry-build; fi
         action="$i"
         ;;
+      --configuration|--config|-c)
+        j="$1"; shift 1
+        extraBuildFlags+=("--arg" "configuration" "$j")
+        ;;
       --install-grub)
         export NIXOS_INSTALL_GRUB=1
         ;;
