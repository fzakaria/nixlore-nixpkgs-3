From: "linarcx" <linarcx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcos-dark-xfce-edition: init at f0ec359
Date: Wed, 20 Mar 2019 14:40:39 +0000
Message-ID: <57967.patch.ac9056d597ff@nixpkgs.nixlore.dev>
In-Reply-To: <57967@nixpkgs.nixlore.dev>
References: <57967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57967/commits/ac9056d597ff92b1cc76ac0ed2a3ac5630f95714
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mcos-mjv-dark-xfce-edition: init at unstable-2018-12-13
---
 .../themes/mcos-dark-xfce-edition/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/data/themes/mcos-dark-xfce-edition/default.nix

diff --git a/pkgs/data/themes/mcos-dark-xfce-edition/default.nix b/pkgs/data/themes/mcos-dark-xfce-edition/default.nix
new file mode 100644
index 000000000000..9110d222d172
--- /dev/null
+++ b/pkgs/data/themes/mcos-dark-xfce-edition/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, gtk-engine-murrine }:
+
+stdenv.mkDerivation rec {
+  name = "mcos-mjv-dark-xfce-edition";
+  version = "unstable-2018-12-13";
+
+  src = fetchFromGitHub {
+    owner = "paullinuxthemer";
+    repo = "McOS-MJV-Dark-XFCE-Edition";
+    rev = "f0ec35990d6235e756faa1afb82158f0967887d8";
+    sha256 = "1gzdlvs2604j4apvrfsqvmqdy8r3wl9zkxkj5nzx6b6p957h4hkp";
+  };
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  installPhase = ''
+    mkdir -p $out/share/themes
+    mv McOS-MJV-Dark-XFCE-Edition-2.2 mcos-mjv-dark-xfce-edition
+    cp -r 'mcos-mjv-dark-xfce-edition' $out/share/themes
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Mac OS-themes(Dark) for the XFCE desktop";
+    homepage = https://github.com/paullinuxthemer/McOS-MJV-Dark-XFCE-Edition;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.linarcx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90daabcf890f..6d57650bc929 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3837,6 +3837,8 @@ in
 
   mcfly = callPackage ../tools/misc/mcfly { };
 
+  mcos-dark-xfce-edition = callPackage ../data/themes/mcos-dark-xfce-edition { };
+
   mdbook = callPackage ../tools/text/mdbook {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
