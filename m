From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] obs-studio-plugins.obs-freeze-filter: replace postInstall with `LINUX_PORTABLE` flag
Date: Sat, 21 Nov 2026 12:31:46 +0000
Message-ID: <591265.patch.9096d9135c55@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/9096d9135c550ed0cd556f22a824ab9bb34ec624
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-freeze-filter/package.nix                | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-freeze-filter/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-freeze-filter/package.nix
index f554c23a74e2..5da4f447e96a 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-freeze-filter/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-freeze-filter/package.nix
@@ -29,12 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    rm -rf "$out/share"
-    mkdir -p "$out/share/obs"
-    mv "$out/data/obs-plugins" "$out/share/obs"
-    rm -rf "$out/obs-plugins" "$out/data"
-  '';
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
 
   dontWrapQtApps = true;
 
