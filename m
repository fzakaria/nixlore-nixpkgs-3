From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] raccoin: fix build with rust 1.100
Date: Sat, 26 Dec 2026 20:32:28 +0000
Message-ID: <607759.patch.42c9ad0fc720@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/42c9ad0fc720d69889194e458956407298c72c31
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ra/raccoin/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
index f2d8963a4609..946613a49e5b 100644
--- a/pkgs/by-name/ra/raccoin/package.nix
+++ b/pkgs/by-name/ra/raccoin/package.nix
@@ -35,6 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
   cargoHash = "sha256-pz3dwIIBQZIwTammiI/UQwM0Iy1ZgC9ntK+qNGv3s24=";
 
+  # Fix build with rust ≥1.100, fixed in ashpd 0.8.2
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/ashpd-*/src/desktop/clipboard.rs \
+      --replace-fail 'self.0.call("SetSelection"' 'self.0.call::<()>("SetSelection"'
+  '';
+
   nativeBuildInputs = [
     pkg-config
     makeWrapper
