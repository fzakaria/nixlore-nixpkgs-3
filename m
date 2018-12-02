From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pmount: add pmount programs module
Date: Sun, 02 Dec 2018 19:20:08 +0000
Message-ID: <51406.patch.d26007af8829@nixpkgs.nixlore.dev>
In-Reply-To: <51406@nixpkgs.nixlore.dev>
References: <51406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51406/commits/d26007af8829c126322b1c84ede1ecccc89adb76
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml |  5 +++++
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/programs/pmount.nix          | 16 ++++++++++++++++
 3 files changed, 22 insertions(+)
 create mode 100644 nixos/modules/programs/pmount.nix

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 65cc166c9a07..4878945a2ce3 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -43,6 +43,11 @@
      <literal>./programs/nm-applet.nix</literal>
     </para>
    </listitem>
+   <listitem>
+    <para>
+     <literal>./programs/pmount.nix</literal>
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e2b2666888cf..549b0fc28602 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -110,6 +110,7 @@
   ./programs/npm.nix
   ./programs/oblogout.nix
   ./programs/plotinus.nix
+  ./programs/pmount.nix
   ./programs/qt5ct.nix
   ./programs/screen.nix
   ./programs/sedutil.nix
diff --git a/nixos/modules/programs/pmount.nix b/nixos/modules/programs/pmount.nix
new file mode 100644
index 000000000000..9a160dbba191
--- /dev/null
+++ b/nixos/modules/programs/pmount.nix
@@ -0,0 +1,16 @@
+{ config, lib, pkgs, ... }:
+
+{
+  options.programs.pmount.enable = lib.mkEnableOption "pmount with setuid wrapper";
+
+  config = lib.mkIf config.programs.pmount.enable {
+
+    security.wrappers = {
+      pmount.source = "${pkgs.pmount.out}/bin/pmount";
+      pumount.source = "${pkgs.pmount.out}/bin/pumount";
+    };
+
+    system.activationScripts.pmount = "mkdir -p /media";
+
+  };
+}
