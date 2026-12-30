From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openvino: enable strictDeps
Date: Wed, 30 Dec 2026 11:43:49 +0000
Message-ID: <609400.patch.d353647b3734@nixpkgs.nixlore.dev>
In-Reply-To: <609400@nixpkgs.nixlore.dev>
References: <609400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609400/commits/d353647b373479dac654a9c465db25fd69161d6e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index ac8ec9a4b6c5..1b65fdea5f04 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -165,6 +165,8 @@ stdenv.mkDerivation (finalAttrs: {
     cudaPackages.cuda_cudart
   ];
 
+  strictDeps = true;
+
   # OpenVINO's shared libraries dlopen Level Zero; preserve its lookup path.
   appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [ "${getLib level-zero}/lib" ];
 
