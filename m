From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikzit: init at 2.0
Date: Tue, 23 Oct 2018 14:44:54 +0000
Message-ID: <48885.patch.e104c0a40eeb@nixpkgs.nixlore.dev>
In-Reply-To: <48885@nixpkgs.nixlore.dev>
References: <48885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48885/commits/e104c0a40eebcac8bb402565e26cef8fa4256631
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tikzit/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/graphics/tikzit/default.nix

diff --git a/pkgs/applications/graphics/tikzit/default.nix b/pkgs/applications/graphics/tikzit/default.nix
new file mode 100644
index 000000000000..fb5acd416111
--- /dev/null
+++ b/pkgs/applications/graphics/tikzit/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, qmake, bison, flex }:
+
+stdenv.mkDerivation rec {
+  name = "tikzit-${version}";
+  version = "2.0";
+
+  src = fetchurl {
+    url = "https://github.com/tikzit/tikzit/archive/v${version}.tar.gz";
+    sha256 = "15gjnkm4nzm49bmmsfs4xs24vknr7i16fwi1830rh8mcp0qlba6i";
+  };
+
+  nativeBuildInputs = [ qmake bison flex ];
+
+  meta = with stdenv.lib; {
+    description = "TikZiT is a graphical tool for rapidly creating graphs and string diagrams using PGF/TikZ";
+    longDescription = ''
+      TikZiT is a super simple GUI editor for graphs and string diagrams. Its
+      native file format is a subset of PGF/TikZ, which means TikZiT files can
+      be included directly in papers typeset using LaTeX.
+    '';
+    homepage = https://tikzit.github.io/;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.nickhu ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70c4050d5882..487e766e9973 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5610,6 +5610,8 @@ with pkgs;
 
   thin-provisioning-tools = callPackage ../tools/misc/thin-provisioning-tools {  };
 
+  tikzit = libsForQt5.callPackage ../applications/graphics/tikzit { };
+
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
 
   timemachine = callPackage ../applications/audio/timemachine { };
