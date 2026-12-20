From: "generalized abstract nonsense" <funsafemath@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: enable intel native context support
Date: Sun, 20 Dec 2026 00:14:19 +0000
Message-ID: <604863.patch.626fa3f1b87b@nixpkgs.nixlore.dev>
In-Reply-To: <604863@nixpkgs.nixlore.dev>
References: <604863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604863/commits/626fa3f1b87bfb1e1ddd30f891ddcff435f33f00
X-GitHub-Login: funsafemath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 987047074baf..ed63f6e2a82f 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -227,6 +227,8 @@ stdenv.mkDerivation (finalAttrs: {
     # This option is ignored when RadeonSI/RADV are not being built.
     (lib.mesonBool "amdgpu-virtio" true)
 
+    (lib.mesonBool "intel-virtio-experimental" true)
+
     # Required for OpenCL
     (lib.mesonOption "clang-libdir" "${lib.getLib llvmPackages.clang-unwrapped}/lib")
 
