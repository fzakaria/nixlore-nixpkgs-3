From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tudu: init at 0.10
Date: Tue, 01 Dec 2015 10:56:25 +0000
Message-ID: <11381.patch.62dcb40fec56@nixpkgs.nixlore.dev>
In-Reply-To: <11381@nixpkgs.nixlore.dev>
References: <11381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11381/commits/62dcb40fec56ff667827a67b98a5950c55a21c26
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/tudu/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/office/tudu/default.nix

diff --git a/pkgs/applications/office/tudu/default.nix b/pkgs/applications/office/tudu/default.nix
new file mode 100644
index 000000000000..e41b0e4683fc
--- /dev/null
+++ b/pkgs/applications/office/tudu/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, ncurses }:
+stdenv.mkDerivation rec {
+
+  name = "tudu-${version}";
+  version = "0.10";
+
+  src = fetchurl {
+    url = "http://code.meskio.net/tudu/${name}.tar.gz";
+    sha256 = "0571wh5hn0hgadyx34zq1zi35pzd7vpwkavm7kzb9hwgn07443x4";
+  };
+
+  buildInputs = [ ncurses ];
+
+  meta = {
+    description = "ncurses-based hierarchical todo list manager with vim-like keybindings";
+    homepage = "http://code.meskio.net/tudu/";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05a015d2e2ac..4f6849706075 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13269,6 +13269,8 @@ let
 
   github-release = callPackage ../development/tools/github/github-release { };
 
+  tudu = callPackage ../applications/office/tudu { };
+
   tuxguitar = callPackage ../applications/editors/music/tuxguitar { };
 
   twister = callPackage ../applications/networking/p2p/twister { };
