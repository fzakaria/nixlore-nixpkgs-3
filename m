From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] zxing-cpp: fix cmake include paths
Date: Sat, 12 Dec 2026 15:19:38 +0000
Message-ID: <601400.patch.87bb5b153f5b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/87bb5b153f5b18910a4aa0d6cf51b54777679542
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151938.mf_eEfY0kdkL6ennbizSR0KJQLUUPbXmgysw2XNi1TA@z>

---
 pkgs/by-name/zx/zxing-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index b9b204dda08a..c09c5cae3115 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -49,6 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "ZXING_WRITERS" "BOTH")
   ];
 
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/ZXing/ZXingTargets.cmake \
+      --replace-fail "\''${_IMPORT_PREFIX}/include" "$dev/include"
+  '';
+
   passthru = {
     tests = {
       inherit (python3.pkgs) zxing-cpp;
