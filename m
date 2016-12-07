From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] numix-icon-theme-square: init at 2016-11-23
Date: Wed, 07 Dec 2016 20:21:19 +0000
Message-ID: <20988.patch.d090e4cc1959@nixpkgs.nixlore.dev>
In-Reply-To: <20988@nixpkgs.nixlore.dev>
References: <20988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20988/commits/d090e4cc195901b261bad93f085a1d1c7206c6c6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icons/numix-icon-theme-square/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/data/icons/numix-icon-theme-square/default.nix

diff --git a/pkgs/data/icons/numix-icon-theme-square/default.nix b/pkgs/data/icons/numix-icon-theme-square/default.nix
new file mode 100644
index 000000000000..1e63bcde6e01
--- /dev/null
+++ b/pkgs/data/icons/numix-icon-theme-square/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, numix-icon-theme }:
+
+stdenv.mkDerivation rec {
+  version = "2016-11-23";
+
+  package-name = "numix-icon-theme-square";
+
+  name = "${package-name}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "numixproject";
+    repo = package-name;
+    rev = "1c30eb02aea3d95c49f95c212702b56e93ac9043";
+    sha256 = "1d2car4dsh1dnim9jlakm035ydqd1f115cagm6zm8gwa5w9annag";
+  };
+
+  buildInputs = [ numix-icon-theme ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/icons
+    cp -a Numix-Square{,-Light} $out/share/icons/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Numix icon theme (square version)";
+    homepage = https://numixproject.org;
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 922af73fd200..1fa9151a83e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11908,6 +11908,8 @@ in
 
   numix-icon-theme-circle = callPackage ../data/icons/numix-icon-theme-circle { };
 
+  numix-icon-theme-square = callPackage ../data/icons/numix-icon-theme-square { };
+
   oldstandard = callPackage ../data/fonts/oldstandard { };
 
   oldsindhi = callPackage ../data/fonts/oldsindhi { };
