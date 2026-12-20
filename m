From: "Adam St. Amand" <adam.stamand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xilinx-bootgen: run pre/post install hooks
Date: Sun, 20 Dec 2026 04:55:32 +0000
Message-ID: <604940.patch.c9c641914eb1@nixpkgs.nixlore.dev>
In-Reply-To: <604940@nixpkgs.nixlore.dev>
References: <604940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604940/commits/c9c641914eb1d61ae741545d73d87172c8bc82a1
X-GitHub-Login: adam-stamand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220045532.Uxu1IDIc_msL4hIee-n4pfmwKjJdJZQ7XRTXsLutk-M@z>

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
