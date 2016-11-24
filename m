From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chrome: init darwin derviation
Date: Thu, 24 Nov 2016 00:46:19 +0000
Message-ID: <20670.patch.374ed92a9d10@nixpkgs.nixlore.dev>
In-Reply-To: <20670@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670/commits/374ed92a9d1053a5663478b7e9d5d0c46e153a69
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/google-chrome/darwin.nix         | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/browsers/google-chrome/darwin.nix

diff --git a/pkgs/applications/networking/browsers/google-chrome/darwin.nix b/pkgs/applications/networking/browsers/google-chrome/darwin.nix
new file mode 100644
index 000000000000..4bdba65173c8
--- /dev/null
+++ b/pkgs/applications/networking/browsers/google-chrome/darwin.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchurl, undmg, chromium }:
+
+with lib;
+
+with chromium.upstream-info;
+
+stdenv.mkDerivation rec {
+  inherit version;
+
+  name = "google-chrome-${version}";
+
+  src = fetchurl {
+    url = "https://dl.google.com/chrome/mac/stable/GGRO/googlechrome.dmg";
+    sha256 = "15yzac36av54hs8jfp1wbqgv8c7sxwf1cj0vbk8sdx8xf8mpax4x";
+  };
+
+  buildInputs = [ undmg ];
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -r . $out/Applications/"Google Chrome.app"
+  '';
+
+  meta = {
+    description = "A freeware web browser developed by Google";
+    homepage = https://www.google.com/chrome/browser/;
+    license = licenses.unfree;
+    maintainers = [ maintainers.matthewbauer ];
+    platforms = platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a02e4d539498..d6c9bdd76126 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13195,7 +13195,9 @@ in
 
   gollum = callPackage ../applications/misc/gollum { };
 
-  google-chrome = callPackage ../applications/networking/browsers/google-chrome { gconf = gnome2.GConf; };
+  google-chrome = if stdenv.isDarwin
+  then callPackage ../applications/networking/browsers/google-chrome/darwin.nix {}
+  else callPackage ../applications/networking/browsers/google-chrome { gconf = gnome2.GConf; };
 
   google-chrome-beta = google-chrome.override { chromium = chromiumBeta; channel = "beta"; };
 
