From: "nil" <93416656+nil-vr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] steam: set GBM_BACKENDS_PATH
Date: Sat, 21 Nov 2026 12:31:55 +0000
Message-ID: <591265.patch.dbcd1a2afc57@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/dbcd1a2afc577bceedd32609dcd1a79a5da08b09
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 0048f5a73d0a..d6dcc756c7ff 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -110,6 +110,7 @@ let
           export __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
           export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
           export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
+          export GBM_BACKENDS_PATH=/run/opengl-driver/lib/gbm:/run/opengl-driver-32/lib/gbm
 
           # Redirect /etc/localtime to our faked location in /usr/share to make pressure-vessel happy
           # See: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/be8ef5fae5ce14e13c18b255a793a2be8ab03ee5/pressure-vessel/runtime.c#L4183-4245
