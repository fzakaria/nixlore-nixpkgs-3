From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: restore webrtc support
Date: Tue, 22 Dec 2026 00:35:05 +0000
Message-ID: <605784.patch.28e2a00e59e9@nixpkgs.nixlore.dev>
In-Reply-To: <605784@nixpkgs.nixlore.dev>
References: <605784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605784/commits/28e2a00e59e99ccefec772c09584417542915f11
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obs-studio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 6b66c96d2a9e..2731e7b00af9 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -55,6 +55,7 @@
   ajaSupport ? stdenv.hostPlatform.isLinux,
   libajantv2,
   decklinkSupport ? false,
+  webrtcSupport ? true,
   blackmagic-desktop-video,
   libdatachannel,
   libvpl,
@@ -236,6 +237,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_PIPEWIRE" pipewireSupport)
     (lib.cmakeBool "ENABLE_AJA" ajaSupport)
     (lib.cmakeBool "ENABLE_BROWSER" browserSupport)
+    (lib.cmakeBool "ENABLE_WEBRTC" webrtcSupport)
     (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
   ]
   ++ optionals isLinux [
