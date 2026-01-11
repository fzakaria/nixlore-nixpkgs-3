From: "Adam St. Amand" <adam.stamand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] xilinx-bootgen: run pre/post install hooks
Date: Sun, 11 Jan 2026 05:18:17 +0000
Message-ID: <478929.patch.ec638e36f7a7@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/ec638e36f7a7e18b8ea07b7fc649459b30970279
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xilinx-bootgen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xi/xilinx-bootgen/package.nix b/pkgs/by-name/xi/xilinx-bootgen/package.nix
index 37deea287b42..edf1f9227fe1 100644
--- a/pkgs/by-name/xi/xilinx-bootgen/package.nix
+++ b/pkgs/by-name/xi/xilinx-bootgen/package.nix
@@ -22,7 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 build/bin/bootgen $out/bin/bootgen
+
+    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script { };
