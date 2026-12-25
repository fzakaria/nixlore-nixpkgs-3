From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitcomet: 0.2.3 -> 0.4.0
Date: Fri, 25 Dec 2026 17:13:51 +0000
Message-ID: <607308.patch.804ac69d4269@nixpkgs.nixlore.dev>
In-Reply-To: <607308@nixpkgs.nixlore.dev>
References: <607308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607308/commits/804ac69d426979018dbb69810bb292dc8e547318
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitcomet/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitcomet/package.nix b/pkgs/by-name/gi/gitcomet/package.nix
index 08279295b70c..f0f87fdcd1ef 100644
--- a/pkgs/by-name/gi/gitcomet/package.nix
+++ b/pkgs/by-name/gi/gitcomet/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   pkg-config,
   desktop-file-utils,
   fontconfig,
@@ -23,17 +24,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitcomet";
-  version = "0.2.3";
+  version = "0.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Auto-Explore";
     repo = "GitComet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V8OFHimks8QzV1sSz0DKR5j1HzMFF3mm81SueH87S9E=";
+    hash = "sha256-K5Y1shWLlyZc/G7uTbIp4dPCr0ZjKvc/lhaQJljEtAk=";
   };
 
-  cargoHash = "sha256-RwrSuN8xaE/QyX5IUbdWc5q7qWnm5MSbbSoq1iKTobY=";
+  cargoHash = "sha256-9rKR6VmCpFe/ExVHgWdT8wcvXul+aMsYiPSw68c0q1o=";
 
   # Disable upstream's rustflags overrides to avoid linker and CPU target issues
   postPatch = ''
@@ -52,6 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zlib
     libxcb
     libxkbcommon
+    aws-lc
   ];
 
   buildNoDefaultFeatures = true;
