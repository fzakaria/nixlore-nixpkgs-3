From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bandwhich: 0.5.1 -> 0.6.0
Date: Mon, 30 Dec 2019 11:41:16 +0000
Message-ID: <76689.patch.1a477dc8954f@nixpkgs.nixlore.dev>
In-Reply-To: <76689@nixpkgs.nixlore.dev>
References: <76689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76689/commits/1a477dc8954fb3e384e2f6f89d62904876f952d1
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rename from `what` to `bandwhich`
- Add Security for darwin
---
 nixos/modules/module-list.nix               |  2 +-
 nixos/modules/programs/bandwhich.nix        | 29 +++++++++++++++++++
 nixos/modules/programs/what.nix             | 29 -------------------
 pkgs/tools/networking/bandwhich/default.nix | 32 +++++++++++++++++++++
 pkgs/tools/networking/what/default.nix      | 30 -------------------
 pkgs/top-level/all-packages.nix             |  6 ++--
 6 files changed, 66 insertions(+), 62 deletions(-)
 create mode 100644 nixos/modules/programs/bandwhich.nix
 delete mode 100644 nixos/modules/programs/what.nix
 create mode 100644 pkgs/tools/networking/bandwhich/default.nix
 delete mode 100644 pkgs/tools/networking/what/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2dc3378bf005..f849278e908d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -95,6 +95,7 @@
   ./programs/adb.nix
   ./programs/atop.nix
   ./programs/autojump.nix
+  ./programs/bandwhich.nix
   ./programs/bash/bash.nix
   ./programs/bcc.nix
   ./programs/browserpass.nix
@@ -159,7 +160,6 @@
   ./programs/wavemon.nix
   ./programs/way-cooler.nix
   ./programs/waybar.nix
-  ./programs/what.nix
   ./programs/wireshark.nix
   ./programs/x2goserver.nix
   ./programs/xfs_quota.nix
diff --git a/nixos/modules/programs/bandwhich.nix b/nixos/modules/programs/bandwhich.nix
new file mode 100644
index 000000000000..5413044f4614
--- /dev/null
+++ b/nixos/modules/programs/bandwhich.nix
@@ -0,0 +1,29 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.programs.bandwhich;
+in {
+  meta.maintainers = with maintainers; [ filalex77 ];
+
+  options = {
+    programs.bandwhich = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to add bandwhich to the global environment and configure a
+          setcap wrapper for it.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = with pkgs; [ bandwhich ];
+    security.wrappers.bandwhich = {
+      source = "${pkgs.bandwhich}/bin/bandwhich";
+      capabilities = "cap_net_raw,cap_net_admin+ep";
+    };
+  };
+}
diff --git a/nixos/modules/programs/what.nix b/nixos/modules/programs/what.nix
deleted file mode 100644
index 02e4eaba723f..000000000000
--- a/nixos/modules/programs/what.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let cfg = config.programs.what;
-in {
-  meta.maintainers = with maintainers; [ filalex77 ];
-
-  options = {
-    programs.what = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to add what to the global environment and configure a
-          setcap wrapper for it.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    environment.systemPackages = with pkgs; [ what ];
-    security.wrappers.what = {
-      source = "${pkgs.what}/bin/what";
-      capabilities = "cap_net_raw,cap_net_admin+ep";
-    };
-  };
-}
diff --git a/pkgs/tools/networking/bandwhich/default.nix b/pkgs/tools/networking/bandwhich/default.nix
new file mode 100644
index 000000000000..21253745cb0a
--- /dev/null
+++ b/pkgs/tools/networking/bandwhich/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, rustPlatform, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bandwhich";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "imsnif";
+    repo = pname;
+    rev = version;
+    sha256 = "0jjqc8sysvw63mwy68z9p16vc1pygrm1wxyll6piwvbbnirpys1y";
+  };
+
+  cargoSha256 = "1rixpljqddwhryddzni5l6m4sjyn1krrj0ig0rzc701am7srhg3a";
+
+  buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
+
+  meta = with stdenv.lib; {
+    description = "A CLI utility for displaying current network utilization";
+    longDescription = ''
+      bandwhich sniffs a given network interface and records IP packet size, cross
+      referencing it with the /proc filesystem on linux or lsof on MacOS. It is
+      responsive to the terminal window size, displaying less info if there is
+      no room for it. It will also attempt to resolve ips to their host name in
+      the background using reverse DNS on a best effort basis.
+    '';
+    homepage = "https://github.com/imsnif/bandwhich";
+    license = licenses.mit;
+    maintainers = with maintainers; [ filalex77 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/networking/what/default.nix b/pkgs/tools/networking/what/default.nix
deleted file mode 100644
index 943ee07fd421..000000000000
--- a/pkgs/tools/networking/what/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, fetchFromGitHub, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "what";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "imsnif";
-    repo = pname;
-    rev = version;
-    sha256 = "1q926w6c4hhf6gim6dn3jfcibgj5zbsgwnf5crmh8wv6a8fg6pxg";
-  };
-
-  cargoSha256 = "1rixpljqddwhryddzni5l6m4sjyn1krrj0ig0rzc701am7srhg3a";
-
-  meta = with lib; {
-    description = "A CLI utility for displaying current network utilization";
-    longDescription = ''
-      what sniffs a given network interface and records IP packet size, cross
-      referencing it with the /proc filesystem on linux or lsof on MacOS. It is
-      responsive to the terminal window size, displaying less info if there is
-      no room for it. It will also attempt to resolve ips to their host name in
-      the background using reverse DNS on a best effort basis.
-    '';
-    homepage = "https://github.com/imsnif/what";
-    license = licenses.mit;
-    maintainers = with maintainers; [ filalex77 ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ebe7ef61b77e..58e138063d2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1085,6 +1085,10 @@ in
 
   backblaze-b2 = python.pkgs.callPackage ../development/tools/backblaze-b2 { };
 
+  bandwhich = callPackage ../tools/networking/bandwhich {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   bar = callPackage ../tools/system/bar {};
 
   base16-shell-preview = callPackage ../misc/base16-shell-preview { };
@@ -7307,8 +7311,6 @@ in
     libpsl = null;
   };
 
-  what = callPackage ../tools/networking/what { };
-
   which = callPackage ../tools/system/which { };
 
   woeusb = callPackage ../tools/misc/woeusb { };
