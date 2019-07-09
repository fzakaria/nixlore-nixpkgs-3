From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] victor-mono: init at 1.2.1
Date: Tue, 09 Jul 2019 20:43:54 +0000
Message-ID: <64544.patch.d24d6142aaed@nixpkgs.nixlore.dev>
In-Reply-To: <64544@nixpkgs.nixlore.dev>
References: <64544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64544/commits/d24d6142aaed4e93122723ede3494d31f3f89aab
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #64465.
---
 pkgs/data/fonts/victor-mono/default.nix | 31 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/fonts/victor-mono/default.nix

diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
new file mode 100644
index 000000000000..d159313f27b5
--- /dev/null
+++ b/pkgs/data/fonts/victor-mono/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchzip }:
+
+let
+  version = "1.2.1";
+in fetchzip rec {
+  name = "victor-mono-${version}";
+
+  url = "https://github.com/rubjo/victor-mono/archive/v1.2.1.zip";
+
+  # Grab VictorMonoAll.zip via versioned zip from github,
+  # instead of unversioned URL on main website.
+  # (they currently hash the same, happily)
+  postFetch = ''
+  unzip -j $downloadedFile \*/public/VictorMonoAll.zip
+
+  mkdir -p $out/share/fonts
+
+  unzip -j VictorMonoAll.zip \*.ttf -d $out/share/fonts/truetype
+  unzip -j VictorMonoAll.zip \*.otf -d $out/share/fonts/opentype
+  '';
+  sha256 = "0gnnymvgc2qm8wl1dyha1ilpwr1c5bz8xy8jxg1kz0m61kr16xac";
+
+  meta = with lib; {
+    description = "Free programming font with cursive italics and ligatures";
+    homepage = https://rubjo.github.io/victor-mono/;
+    maintainers = with maintainers; [ dtzWill ];
+    license = licenses.mit; # see LICENSE.txt in unpacked zip
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c68fea1cf5ae..81976e4b9960 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16776,6 +16776,8 @@ in
 
   vegur = callPackage ../data/fonts/vegur { };
 
+  victor-mono = callPackage ../data/fonts/victor-mono { };
+
   vistafonts = callPackage ../data/fonts/vista-fonts { };
 
   vistafonts-chs = callPackage ../data/fonts/vista-fonts-chs { };
