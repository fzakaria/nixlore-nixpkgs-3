From: "Mounium" <muoniurn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maia-icon-theme: init at 23235fa
Date: Wed, 03 Aug 2016 10:03:37 +0000
Message-ID: <17478.patch.bebc28d08bfd@nixpkgs.nixlore.dev>
In-Reply-To: <17478@nixpkgs.nixlore.dev>
References: <17478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17478/commits/bebc28d08bfdb5c30db53958e0082a26d062ab9d
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/maia-icon-theme/default.nix | 28 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/data/icons/maia-icon-theme/default.nix

diff --git a/pkgs/data/icons/maia-icon-theme/default.nix b/pkgs/data/icons/maia-icon-theme/default.nix
new file mode 100644
index 000000000000..492a4627de33
--- /dev/null
+++ b/pkgs/data/icons/maia-icon-theme/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  name = "maia-icon-theme";
+
+  src = fetchFromGitHub {
+    owner = "manjaro";
+    repo = "artwork-maia";
+    rev = "23235fa56e6111d30e9f92576030cc855a0facbe";
+    sha256 = "1d5bv13gds1nx88pc6a9gkrz1lb8sji0wcc5h3bf4mjw0q072nfr";
+  };
+
+  dontBuild = true;
+  
+  installPhase = ''
+    install -dm 755 $out/share/icons
+    rm icons/CMakeLists.txt
+    cp -dr --no-preserve='ownership' icons $out/share/icons/Maia
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Icons based on Breeze and Super Flat Remix";
+    homepage = https://github.com/manjaro/artwork-maia;
+    licence = licenses.free;
+    maintainers = [ maintainers.mounium ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 313d0bd86628..b2f716499bb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12023,6 +12023,8 @@ in
   # lohit-fonts.kashmiri lohit-fonts.konkani lohit-fonts.maithili lohit-fonts.sindhi
   lohit-fonts = recurseIntoAttrs ( callPackages ../data/fonts/lohit-fonts { } );
 
+  maia-icon-theme = callPackage ../data/icons/maia-icon-theme { };
+
   marathi-cursive = callPackage ../data/fonts/marathi-cursive { };
 
   man-pages = callPackage ../data/documentation/man-pages { };
