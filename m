From: "generalized abstract nonsense" <funsafemath@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virglrenderer: enable i915 and panfrost native context support
Date: Sun, 20 Dec 2026 01:12:59 +0000
Message-ID: <604884.patch.6650f961d9d0@nixpkgs.nixlore.dev>
In-Reply-To: <604884@nixpkgs.nixlore.dev>
References: <604884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604884/commits/6650f961d9d0ac1065ce357f94e76b0cb9b710d3
X-GitHub-Login: funsafemath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virglrenderer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index 34baba6b2676..ef279971b919 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
           [
             "amdgpu-experimental"
             "asahi"
+            "i915-experimental"
+            "panfrost-experimental"
           ]
           # "MSM renderer doesn't support 32bit ARM target"
           # https://gitlab.freedesktop.org/virgl/virglrenderer/-/blob/ea7db39433c40e9799f2dfdbf63e0b4754a0dd3d/meson.build#L338-340
