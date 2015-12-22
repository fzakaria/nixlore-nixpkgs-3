From: "Tim Williams" <info@timphilipwilliams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CopyQ-2.5.0 clipboard manager
Date: Tue, 22 Dec 2015 22:04:23 +0000
Message-ID: <11887.patch.20d3a70f3f3a@nixpkgs.nixlore.dev>
In-Reply-To: <11887@nixpkgs.nixlore.dev>
References: <11887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11887/commits/20d3a70f3f3adf375b38be918b3900d1ab34c844
X-GitHub-Login: willtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      |  1 +
 pkgs/applications/misc/copyq/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/misc/copyq/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index e19970fe9144..51cf8954fae2 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -320,6 +320,7 @@
   vmandela = "Venkateswara Rao Mandela <venkat.mandela@gmail.com>";
   vozz = "Oliver Hunt <oliver.huntuk@gmail.com>";
   wedens = "wedens <kirill.wedens@gmail.com>";
+  willtim = "Tim Philip Williams <tim.williams.public@gmail.com>";
   winden = "Antonio Vargas Gonzalez <windenntw@gmail.com>";
   wizeman = "Ricardo M. Correia <rcorreia@wizy.org>";
   wjlroe = "William Roe <willroe@gmail.com>";
diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
new file mode 100644
index 000000000000..870ae64c96e7
--- /dev/null
+++ b/pkgs/applications/misc/copyq/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl, cmake, makeWrapper, qt4, libXfixes, libXtst}:
+
+let version = "2.5.0";
+in
+stdenv.mkDerivation rec {
+  name = "CopyQ-${version}";
+  src  = fetchurl {
+    url    = "https://github.com/hluk/CopyQ/archive/v${version}.tar.gz";
+    sha256 = "7726745056e8d82625531defc75b2a740d3c42131ecce1f3181bc0a0bae51fb1";
+  };
+
+  buildInputs = [ cmake makeWrapper qt4 libXfixes libXtst ];
+
+  meta = with stdenv.lib; {
+    homepage    = "https://hluk.github.io/CopyQ";
+    description = "Clipboard Manager with Advanced Features";
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ willtim ];
+    # NOTE: CopyQ supports windows and osx, but I cannot test these.
+    # OSX build requires QT5.
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1b778a95cb3..2cf26ead638f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11263,6 +11263,8 @@ let
 
   constant-detune-chorus = callPackage ../applications/audio/constant-detune-chorus { };
 
+  copyq = callPackage ../applications/misc/copyq { };
+
   coriander = callPackage ../applications/video/coriander {
     inherit (gnome) libgnomeui GConf;
   };
