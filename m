From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] ethabi: init at 0.2.0-unstable-2016-08-17
Date: Thu, 11 Aug 2016 19:32:56 +0000
Message-ID: <17670.patch.dac5523bfa2b@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/dac5523bfa2bbb577712122c9de43b566f797af2
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix |  1 +
 pkgs/applications/altcoins/ethabi.nix  | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  1 +
 3 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/altcoins/ethabi.nix

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 08d3a6498d43..f9ac3c554383 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -28,6 +28,7 @@ rec {
   namecoind = callPackage ./namecoind.nix { };
 
   parity = callPackage ./parity.nix { };
+  ethabi = callPackage ./ethabi.nix { };
 
   primecoin  = callPackage ./primecoin.nix { withGui = true; };
   primecoind = callPackage ./primecoin.nix { withGui = false; };
diff --git a/pkgs/applications/altcoins/ethabi.nix b/pkgs/applications/altcoins/ethabi.nix
new file mode 100644
index 000000000000..4d7cb66a8e79
--- /dev/null
+++ b/pkgs/applications/altcoins/ethabi.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "ethabi-${version}";
+  version = "0.2.0-unstable-2016-08-17";
+
+  src = fetchFromGitHub {
+    owner = "ethcore";
+    repo = "ethabi";
+    rev = "2b6e8e4173ed9fdfd4c8028fccc8130b9eb5491d";
+    sha256 = "1nhgggs4m41bsws9q2174jlv0q4f5nwm0ia24sh8rmagpvp3dsqi";
+  };
+
+  depsSha256 = "16r2p0zsypr3q814jalpmmlw4fh6d8ychjm74z5dfb1yvs1y2xzc";
+
+  meta = {
+    description = "Ethereum function call encoding (ABI) utility";
+    homepage = https://github.com/ethcore/ethabi/;
+    inherit version;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5a7241d5099..32a7498cc551 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12328,6 +12328,7 @@ in
 
   go-ethereum = self.altcoins.go-ethereum;
   parity = self.altcoins.parity;
+  ethabi = self.altcoins.ethabi;
 
   aumix = callPackage ../applications/audio/aumix {
     gtkGUI = false;
