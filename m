From: "Agent" <max.blomstervall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanban: 0.9.0 -> 0.14.0
Date: Fri, 25 Dec 2026 20:28:04 +0000
Message-ID: <607366.patch.04d40a32dc60@nixpkgs.nixlore.dev>
In-Reply-To: <607366@nixpkgs.nixlore.dev>
References: <607366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607366/commits/04d40a32dc60f448190eea701fab58b569b2cff6
X-GitHub-Login: fulsomenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (qwen4:35b-a3b)
---
 pkgs/by-name/ka/kanban/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index 0436293fb3bc..4cc466a7cb4f 100644
--- a/pkgs/by-name/ka/kanban/package.nix
+++ b/pkgs/by-name/ka/kanban/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanban";
-  version = "0.9.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "kanban-rs";
     repo = "kanban";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g9gpnYLuK7sIJ6HFz5aG9LcsHvb1NLuSRCz4+XwRwIc=";
+    hash = "sha256-aWrhvmYulJN5+46RlQIMBLPjiwokv08Aa+WmVYoXXWA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.GIT_COMMIT_HASH = finalAttrs.src.rev;
 
-  cargoHash = "sha256-hiVIgX/GNGsXoCrDECnML0EDCTHu9zKaGFduwT/20uY=";
+  cargoHash = "sha256-Uqv7LQo85DsF7sp79EGwSFFi8zwJ8IbFsPzPuxduezw=";
   __darwinAllowLocalNetworking = true;
 
   passthru.updateScript = nix-update-script { };
