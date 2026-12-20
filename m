From: "generalized abstract nonsense" <funsafemath@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: enable intel and panfrost native context support
Date: Sun, 20 Dec 2026 00:14:19 +0000
Message-ID: <604863.patch.6399e2ca24f7@nixpkgs.nixlore.dev>
In-Reply-To: <604863@nixpkgs.nixlore.dev>
References: <604863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604863/commits/6399e2ca24f71d8f313e199cb1185cab98439c28
X-GitHub-Login: funsafemath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 987047074baf..18d93aea70f9 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -227,6 +227,10 @@ stdenv.mkDerivation (finalAttrs: {
     # This option is ignored when RadeonSI/RADV are not being built.
     (lib.mesonBool "amdgpu-virtio" true)
 
+    (lib.mesonBool "intel-virtio-experimental" true)
+
+    (lib.mesonBool "panfrost-virtio" true)
+
     # Required for OpenCL
     (lib.mesonOption "clang-libdir" "${lib.getLib llvmPackages.clang-unwrapped}/lib")
 
