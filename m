From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] steam: init darwin derivation
Date: Thu, 24 Nov 2016 00:46:18 +0000
Message-ID: <20670.patch.ab028dfadec7@nixpkgs.nixlore.dev>
In-Reply-To: <20670@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670/commits/ab028dfadec7798a9d084bed09169ecf1d1d1f5a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/darwin.nix     | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  5 +++--
 2 files changed, 31 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/games/steam/darwin.nix

diff --git a/pkgs/games/steam/darwin.nix b/pkgs/games/steam/darwin.nix
new file mode 100644
index 000000000000..b9970e261be0
--- /dev/null
+++ b/pkgs/games/steam/darwin.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, lib, undmg }:
+
+stdenv.mkDerivation rec {
+  version = "1476379980";
+  name = "steam-${version}";
+
+  src = fetchurl {
+    url = "https://steamcdn-a.akamaihd.net/client/installer/steam.dmg";
+    sha256 = "1xmc4qiqgdm8vslm8p890mh1b0dbdkc8cbjwf6bl9i0bcf3g8v6a";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -r . $out/Applications/Steam.app
+  '';
+
+  meta = with lib; {
+    description = "A digital distribution platform";
+    homepage = http://store.steampowered.com/;
+    license = licenses.unfreeRedistributable;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ jagajaga ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f36d8bcd4136..a02e4d539498 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15860,11 +15860,12 @@ in
 
   steamPackages = callPackage ../games/steam { };
 
-  steam = steamPackages.steam-chrootenv.override {
+  steam = if stdenv.isDarwin then callPackage ../games/steam/darwin.nix {}
+  else if stdenv.isLinux then steamPackages.steam-chrootenv.override {
     # DEPRECATED
     withJava = config.steam.java or false;
     withPrimus = config.steam.primus or false;
-  };
+  } else null;
 
   steam-run = steam.run;
 
