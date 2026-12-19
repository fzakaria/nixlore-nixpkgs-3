From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daggerfall-unity: Move non-existing argument to regular variable
Date: Sat, 19 Dec 2026 21:40:21 +0000
Message-ID: <604811.patch.85aad9bb6a1a@nixpkgs.nixlore.dev>
In-Reply-To: <604811@nixpkgs.nixlore.dev>
References: <604811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604811/commits/85aad9bb6a1a587fb3b867d6a407f44e85a63f63
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daggerfall-unity/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index c44e5078dae4..f3e9ce57de9b 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -38,16 +38,17 @@ let
       meta.license = lib.licenses.unfree;
     })
   ];
+
+  zipVersion = "1.1.1";
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  zipVersion = "1.1.1";
-  version = "${finalAttrs.zipVersion}-cve-2025";
+  version = "${zipVersion}-cve-2025";
 
   __structuredAttrs = true;
 
   src = fetchzip {
-    url = "https://github.com/Interkarma/daggerfall-unity/releases/download/v${finalAttrs.version}/dfu_linux_64bit-v${finalAttrs.zipVersion}.zip";
+    url = "https://github.com/Interkarma/daggerfall-unity/releases/download/v${finalAttrs.version}/dfu_linux_64bit-v${zipVersion}.zip";
     hash = "sha256-JuhhVLpREM9e9UtlDttvFUhHWpH7Sh79OEo1OM4ggKA=";
     stripRoot = false;
   };
