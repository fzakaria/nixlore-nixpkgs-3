From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byobu 5.37 integration
Date: Mon, 06 May 2013 11:10:53 +0000
Message-ID: <506.patch.fd8e249b5da4@nixpkgs.nixlore.dev>
In-Reply-To: <506@nixpkgs.nixlore.dev>
References: <506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506/commits/fd8e249b5da4845f5b68419991e5d18c8e5a275d
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/byobu/default.nix | 32 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/byobu/default.nix

diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
new file mode 100644
index 000000000000..6766e0bb474f
--- /dev/null
+++ b/pkgs/tools/misc/byobu/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, ncurses }:
+
+stdenv.mkDerivation rec {
+  name = "byobu-5.37";
+
+  src = fetchurl {
+    url = "https://launchpad.net/byobu/trunk/5.37/+download/byobu_5.37.orig.tar.gz";
+    sha256 = "e9fec9c03ebdfbeb42d08e8e7a7e45d873e1a5d5f7984a39793e37fe7cc30688";
+  };
+
+  doCheck = true;
+
+  meta = {
+    homepage = https://launchpad.net/byobu/;
+    description = "Byobu is a GPLv3 open source text-based window manager and terminal multiplexer.";
+
+    longDescription =
+      ''Byobu is a GPLv3 open source text-based window manager and terminal multiplexer. 
+        It was originally designed to provide elegant enhancements to the otherwise functional, 
+        plain, practical GNU Screen, for the Ubuntu server distribution. 
+        Byobu now includes an enhanced profiles, convenient keybindings, 
+        configuration utilities, and toggle-able system status notifications for both 
+        the GNU Screen window manager and the more modern Tmux terminal multiplexer, 
+        and works on most Linux, BSD, and Mac distributions.
+      '';
+
+    license = stdenv.lib.licenses.gpl3;
+
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.qknight ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3a7f03e14b9..6948ecb87733 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -494,6 +494,8 @@ let
 
   btrfsProgs = callPackage ../tools/filesystems/btrfsprogs { };
 
+  byobu = callPackage ../tools/misc/byobu { };
+
   catdoc = callPackage ../tools/text/catdoc { };
 
   dlx = callPackage ../misc/emulators/dlx { };
