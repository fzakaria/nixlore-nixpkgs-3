From: "Yucheng Zhang" <yu@cheng.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] inziu-iosevka: init at 1.13.2
Date: Wed, 25 Apr 2018 11:52:51 +0000
Message-ID: <39477.patch.42ecb0dd949c@nixpkgs.nixlore.dev>
In-Reply-To: <39477@nixpkgs.nixlore.dev>
References: <39477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39477/commits/42ecb0dd949cac7040878882904dfb07db3e7894
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/inziu-iosevka/default.nix | 31 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/fonts/inziu-iosevka/default.nix

diff --git a/pkgs/data/fonts/inziu-iosevka/default.nix b/pkgs/data/fonts/inziu-iosevka/default.nix
new file mode 100644
index 000000000000..536f5cb0c61d
--- /dev/null
+++ b/pkgs/data/fonts/inziu-iosevka/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, p7zip }:
+
+stdenv.mkDerivation rec {
+  version = "1.13.2";
+  name = "inziu-iosevka-${version}";
+
+  package = fetchurl {
+    url = "http://7xpdnl.dl1.z0.glb.clouddn.com/inziu-iosevka-ttfs-${version}.7z";
+    sha256 = "1i7qqcv1x6s1xkp687wq79zqg9ly6a7l5mnmg1iqgfgcbglgjbaw";
+  };
+
+  nativeBuildInputs = [ p7zip ];
+
+  unpackPhase = ''
+    7z x $package
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf $out/share/fonts/truetype
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Inziu Iosevka font";
+    homepage = https://be5invis.github.io/Iosevka/inziu;
+    # license is clarified here: https://github.com/be5invis/Iosevka/issues/265
+    license = licenses.ofl;
+    maintainers = [ maintainers.ChengCat ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9bbbbf396c5..7518ed65a7a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14365,6 +14365,8 @@ with pkgs;
 
   input-fonts = callPackage ../data/fonts/input-fonts { };
 
+  inziu-iosevka = callPackage ../data/fonts/inziu-iosevka { };
+
   iosevka = callPackage ../data/fonts/iosevka {
     nodejs = nodejs-8_x;
   };
