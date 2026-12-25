From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.cuda_cudart: use structured attributes in the host header test
Date: Fri, 25 Dec 2026 22:27:11 +0000
Message-ID: <607420.patch.5c52d79eaee2@nixpkgs.nixlore.dev>
In-Reply-To: <607420@nixpkgs.nixlore.dev>
References: <607420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607420/commits/5c52d79eaee276e426df3b20ae0b1397948ee43c
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/pull/607420#discussion_r5086831731
Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 pkgs/development/cuda-modules/packages/cuda_cudart.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index 17c5dc8d8c4e..d279e3c80921 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -110,6 +110,7 @@ buildRedist (finalAttrs: {
 
   passthru.tests.host-headers = backendStdenv.mkDerivation {
     name = "${finalAttrs.finalPackage.name}-host-headers";
+    __structuredAttrs = true;
     strictDeps = true;
     buildInputs = [ finalAttrs.finalPackage ];
     buildCommand = ''
