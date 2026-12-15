From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfabric: fix build with cuda 12
Date: Tue, 15 Dec 2026 01:23:30 +0000
Message-ID: <602597.patch.bb43ba209d0d@nixpkgs.nixlore.dev>
In-Reply-To: <602597@nixpkgs.nixlore.dev>
References: <602597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602597/commits/bb43ba209d0de0a5e5d8bdc62394b3b3be189208
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 57decd394a400b27bfae2c3a3bd439d561311405)
---
 pkgs/by-name/li/libfabric/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libfabric/package.nix b/pkgs/by-name/li/libfabric/package.nix
index 6f469ef8de6a..27711ab4f69e 100644
--- a/pkgs/by-name/li/libfabric/package.nix
+++ b/pkgs/by-name/li/libfabric/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
         cuda_cudart
         cuda_nvml_dev
       ]
+      ++ lib.optionals (cudaOlder "13.0") [ (lib.getInclude cuda_nvcc) ]
     );
 
   configureFlags = [
