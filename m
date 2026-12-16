From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-scene-as-transition: use `LINUX_PORTABLE` flag
Date: Wed, 16 Dec 2026 06:55:15 +0000
Message-ID: <603087.patch.9d506ba348ca@nixpkgs.nixlore.dev>
In-Reply-To: <603087@nixpkgs.nixlore.dev>
References: <603087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603087/commits/9d506ba348cad6fa85de013deb6a693fb696df21
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-scene-as-transition/package.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix
index ec3bc7b94425..6ad2fbed1751 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
 
   passthru.updateScript = nix-update-script { };
 
