From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rift-wm: 0.8.5 -> 0.9.4
Date: Tue, 01 Dec 2026 06:09:27 +0000
Message-ID: <595960.patch.fcd269fa6014@nixpkgs.nixlore.dev>
In-Reply-To: <595960@nixpkgs.nixlore.dev>
References: <595960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595960/commits/fcd269fa6014a76524503e7d9887d4d5f1972405
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rift-wm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index c08c97c5e3b5..5284d2f4c94c 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -8,21 +8,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rift-wm";
-  version = "0.8.5";
+  version = "0.9.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "acsandmann";
     repo = "rift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5DBFfe4WIbFRg1hCg61h33QMvORrLkA6iHBSmUA2LJo=";
+    hash = "sha256-y87GZv+zRi6ILJzvZARHVOWXDVk6dt2xwcZyTZjLzYk=";
   };
 
   nativeBuildInputs = [
     apple-sdk
   ];
 
-  cargoHash = "sha256-UbXSHPfv69Pq7X/JWAwK4mf2Kx9Reap35ubgUzKrnME=";
+  cargoHash = "sha256-N06wPm7OwESqltwoKXeQPTlbd6DHdnnWmte7nGPv0Qw=";
   useNextest = true; # CI uses nextest.
 
   passthru.updateScript = nix-update-script { };
