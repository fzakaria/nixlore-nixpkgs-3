From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] treewide: remove udev-rules only packages
Date: Fri, 20 Sep 2019 21:22:11 +0000
Message-ID: <69168.patch.38e678bbeecb@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168/commits/38e678bbeecbdd15acddaa02797426acbef34f45
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These aren’t really package and instead should be moved to their
respective nixos module.
---
 nixos/modules/hardware/udev-rules/ledger.nix  | 30 ++++++++++++++++++-
 .../modules/hardware/udev-rules/logitech.nix  | 17 ++++++++++-
 .../modules/hardware/udev-rules/nitrokey.nix  | 28 +++++++++++++----
 .../linux/ledger-udev-rules/default.nix       | 29 ------------------
 .../linux/logitech-udev-rules/default.nix     | 19 ------------
 .../security/nitrokey-app/udev-rules.nix      | 25 ----------------
 pkgs/top-level/all-packages.nix               |  5 ----
 7 files changed, 68 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/ledger-udev-rules/default.nix
 delete mode 100644 pkgs/os-specific/linux/logitech-udev-rules/default.nix
 delete mode 100644 pkgs/tools/security/nitrokey-app/udev-rules.nix

diff --git a/nixos/modules/hardware/udev-rules/ledger.nix b/nixos/modules/hardware/udev-rules/ledger.nix
index 41abe74315a0..bb72ec742fb5 100644
--- a/nixos/modules/hardware/udev-rules/ledger.nix
+++ b/nixos/modules/hardware/udev-rules/ledger.nix
@@ -5,10 +5,38 @@ with lib;
 let
   cfg = config.hardware.ledger;
 
+  ledger-rules = pkgs.stdenv.mkDerivation {
+    pname = "ledger-udev-rules";
+    version = "unstable-2019-02-13";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "LedgerHQ";
+      repo = "udev-rules";
+      rev = "20cc1651eb551c4855aaa56628c77eaeb3031c22";
+      sha256 = "0riydkc4in10pv4qlrvbg3w78qsvxly5caa3zwyqcmsm5fmprqky";
+    };
+
+    dontBuild = true;
+    dontConfigure = true;
+
+    installPhase = ''
+      mkdir -p $out/lib/udev/rules.d
+      cp 20-hw1.rules $out/lib/udev/rules.d/20-ledger.rules
+    '';
+
+    meta = with pkgs.stdenv.lib; {
+      description = "udev rules for Ledger devices";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ asymmetric ];
+      platforms = platforms.linux;
+      homepage = https://github.com/LedgerHQ/udev-rules;
+    };
+  };
+
 in {
   options.hardware.ledger.enable = mkEnableOption "udev rules for Ledger devices";
 
   config = mkIf cfg.enable {
-    services.udev.packages = [ pkgs.ledger-udev-rules ];
+    services.udev.packages = [ ledger-rules ];
   };
 }
diff --git a/nixos/modules/hardware/udev-rules/logitech.nix b/nixos/modules/hardware/udev-rules/logitech.nix
index d6f43bdddcc8..bb2b1b83e551 100644
--- a/nixos/modules/hardware/udev-rules/logitech.nix
+++ b/nixos/modules/hardware/udev-rules/logitech.nix
@@ -5,6 +5,21 @@ with lib;
 let
   cfg = config.hardware.logitech;
 
+  logitech-rules = pkgs.stdenv.mkDerivation {
+    pname = "logitech-udev-rules";
+    inherit (pkgs.solaar) version;
+
+    buildCommand = ''
+      install -Dm644 -t $out/etc/udev/rules.d ${pkgs.solaar.src}/rules.d/*.rules
+    '';
+
+    meta = with pkgs.stdenv.lib; {
+      description = "udev rules for Logitech devices";
+      inherit (pkgs.solaar.meta) homepage license platforms;
+      maintainers = with maintainers; [ peterhoeg ];
+    };
+  };
+
 in {
   options.hardware.logitech = {
     enable = mkEnableOption "Logitech Devices";
@@ -23,6 +38,6 @@ in {
 
     # ltunifi and solaar both provide udev rules but the most up-to-date have been split
     # out into a dedicated derivation
-    services.udev.packages = with pkgs; [ logitech-udev-rules ];
+    services.udev.packages = [ logitech-rules ];
   };
 }
diff --git a/nixos/modules/hardware/udev-rules/nitrokey.nix b/nixos/modules/hardware/udev-rules/nitrokey.nix
index 02e4c3f46f8d..ec6a34a29ee5 100644
--- a/nixos/modules/hardware/udev-rules/nitrokey.nix
+++ b/nixos/modules/hardware/udev-rules/nitrokey.nix
@@ -6,6 +6,28 @@ let
 
   cfg = config.hardware.nitrokey;
 
+  nitrokey-rules = pkgs.stdenv.mkDerivation {
+    name = "nitrokey-udev-rules-${pkgs.stdenv.lib.getVersion pkgs.nitrokey-app}";
+
+    inherit (pkgs.nitrokey-app) src;
+
+    dontBuild = true;
+
+    patchPhase = ''
+      substituteInPlace libnitrokey/data/41-nitrokey.rules --replace plugdev "${cfg.group}"
+    '';
+
+    installPhase = ''
+      mkdir -p $out/etc/udev/rules.d
+      cp libnitrokey/data/41-nitrokey.rules $out/etc/udev/rules.d
+    '';
+
+    meta = {
+      description = "udev rules for Nitrokeys";
+      inherit (pkgs.nitrokey-app.meta) homepage license maintainers;
+    };
+  };
+
 in
 
 {
@@ -31,11 +53,7 @@ in
   };
 
   config = mkIf cfg.enable {
-    services.udev.packages = [
-      (pkgs.nitrokey-udev-rules.override (attrs:
-        { inherit (cfg) group; }
-      ))
-    ];
+    services.udev.packages = [ nitrokey-rules ];
     users.groups.${cfg.group} = {};
   };
 }
diff --git a/pkgs/os-specific/linux/ledger-udev-rules/default.nix b/pkgs/os-specific/linux/ledger-udev-rules/default.nix
deleted file mode 100644
index 96c60f6ea56e..000000000000
--- a/pkgs/os-specific/linux/ledger-udev-rules/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation {
-  pname = "ledger-udev-rules";
-  version = "unstable-2019-02-13";
-
-  src = fetchFromGitHub {
-    owner = "LedgerHQ";
-    repo = "udev-rules";
-    rev = "20cc1651eb551c4855aaa56628c77eaeb3031c22";
-    sha256 = "0riydkc4in10pv4qlrvbg3w78qsvxly5caa3zwyqcmsm5fmprqky";
-  };
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  installPhase = ''
-    mkdir -p $out/lib/udev/rules.d
-    cp 20-hw1.rules $out/lib/udev/rules.d/20-ledger.rules
-  '';
-
-  meta = with stdenv.lib; {
-    description = "udev rules for Ledger devices";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ asymmetric ];
-    platforms = platforms.linux;
-    homepage = https://github.com/LedgerHQ/udev-rules;
-  };
-}
diff --git a/pkgs/os-specific/linux/logitech-udev-rules/default.nix b/pkgs/os-specific/linux/logitech-udev-rules/default.nix
deleted file mode 100644
index 369f412fbfc5..000000000000
--- a/pkgs/os-specific/linux/logitech-udev-rules/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ stdenv, solaar }:
-
-# ltunifi and solaar both provide udev rules but solaar's rules are more
-# up-to-date so we simply use that instead of having to maintain our own rules
-
-stdenv.mkDerivation {
-  pname = "logitech-udev-rules";
-  inherit (solaar) version;
-
-  buildCommand = ''
-    install -Dm644 -t $out/etc/udev/rules.d ${solaar.src}/rules.d/*.rules
-  '';
-
-  meta = with stdenv.lib; {
-    description = "udev rules for Logitech devices";
-    inherit (solaar.meta) homepage license platforms;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/tools/security/nitrokey-app/udev-rules.nix b/pkgs/tools/security/nitrokey-app/udev-rules.nix
deleted file mode 100644
index a89fa7238269..000000000000
--- a/pkgs/tools/security/nitrokey-app/udev-rules.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, nitrokey-app
-, group ? "nitrokey"
-}:
-
-stdenv.mkDerivation {
-  name = "nitrokey-udev-rules-${stdenv.lib.getVersion nitrokey-app}";
-
-  inherit (nitrokey-app) src;
-
-  dontBuild = true;
-
-  patchPhase = ''
-    substituteInPlace libnitrokey/data/41-nitrokey.rules --replace plugdev "${group}"
-  '';
-
-  installPhase = ''
-    mkdir -p $out/etc/udev/rules.d
-    cp libnitrokey/data/41-nitrokey.rules $out/etc/udev/rules.d
-  '';
-
-  meta = {
-    description = "udev rules for Nitrokeys";
-    inherit (nitrokey-app.meta) homepage license maintainers;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3e5b2f44b99..77ba45ad25d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16803,8 +16803,6 @@ in
 
   league-of-moveable-type = callPackage ../data/fonts/league-of-moveable-type {};
 
-  ledger-udev-rules = callPackage ../os-specific/linux/ledger-udev-rules {};
-
   inherit (callPackages ../data/fonts/redhat-liberation-fonts { })
     liberation_ttf_v1
     liberation_ttf_v2
@@ -16839,8 +16837,6 @@ in
 
   lobster-two = callPackage ../data/fonts/lobster-two {};
 
-  logitech-udev-rules = callPackage ../os-specific/linux/logitech-udev-rules {};
-
   # lohit-fonts.assamese lohit-fonts.bengali lohit-fonts.devanagari lohit-fonts.gujarati lohit-fonts.gurmukhi
   # lohit-fonts.kannada lohit-fonts.malayalam lohit-fonts.marathi lohit-fonts.nepali lohit-fonts.odia
   # lohit-fonts.tamil-classical lohit-fonts.tamil lohit-fonts.telugu
@@ -24704,7 +24700,6 @@ in
   xrq = callPackage ../applications/misc/xrq { };
 
   nitrokey-app = libsForQt5.callPackage ../tools/security/nitrokey-app { };
-  nitrokey-udev-rules = callPackage ../tools/security/nitrokey-app/udev-rules.nix { };
 
   fpm2 = callPackage ../tools/security/fpm2 { };
 
