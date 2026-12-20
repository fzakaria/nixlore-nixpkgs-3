From: "Adam St. Amand" <adam.stamand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xilinx-bootgen: xilinx_v2024.2 -> xilinx_v2026.2
Date: Sun, 20 Dec 2026 04:55:31 +0000
Message-ID: <604940.patch.8140b05134d9@nixpkgs.nixlore.dev>
In-Reply-To: <604940@nixpkgs.nixlore.dev>
References: <604940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604940/commits/8140b05134d9bae8614f1586a55818249b90bf75
X-GitHub-Login: adam-stamand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220045531.aFK22TfaTtSxAkHsjcFvM_9Ni8D3kFO25YPzzvqWYMs@z>

Release: https://github.com/Xilinx/bootgen/releases/tag/xilinx_v2026.2

The binary is now built into build/bin/. The package description now
lists Versal and Spartan UltraScale+, which `bootgen -arch` accepts.
---
 pkgs/by-name/xi/xilinx-bootgen/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xi/xilinx-bootgen/package.nix b/pkgs/by-name/xi/xilinx-bootgen/package.nix
index 57abaf0e36d6..37deea287b42 100644
--- a/pkgs/by-name/xi/xilinx-bootgen/package.nix
+++ b/pkgs/by-name/xi/xilinx-bootgen/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xilinx-bootgen";
-  version = "xilinx_v2024.2";
+  version = "xilinx_v2026.2";
 
   src = fetchFromGitHub {
     owner = "xilinx";
     repo = "bootgen";
     rev = finalAttrs.version;
-    hash = "sha256-t165nTG4IkI3WrcS3ZryINmAOVzfctxg5zY3oqmNtLw=";
+    hash = "sha256-OWevI0fckwRmEnezKIbPu9gR1Ku2aVgZeyItehnEQ3g=";
   };
 
   buildInputs = [ openssl ];
@@ -22,13 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   installPhase = ''
-    install -Dm755 bootgen $out/bin/bootgen
+    install -Dm755 build/bin/bootgen $out/bin/bootgen
   '';
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Generate Boot Images for Xilinx Zynq and ZU+ SoCs";
+    description = "Generate Boot Images for Xilinx Zynq, ZU+, Versal and Spartan UltraScale+ SoCs";
     longDescription = ''
       Bootgen for Xilinx Zynq and ZU+ SoCs, without code related to generating
       obfuscated key and without code to support FPGA encryption and
