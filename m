From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanban: 0.14.0 -> 0.14.1
Date: Fri, 01 Jan 2027 07:02:25 +0000
Message-ID: <610065.patch.ad6fb06e60b8@nixpkgs.nixlore.dev>
In-Reply-To: <610065@nixpkgs.nixlore.dev>
References: <610065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610065/commits/ad6fb06e60b84779cec0322c0fc2908fb0c604d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanban/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index 4cc466a7cb4f..445d906c806d 100644
--- a/pkgs/by-name/ka/kanban/package.nix
+++ b/pkgs/by-name/ka/kanban/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanban";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "kanban-rs";
     repo = "kanban";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aWrhvmYulJN5+46RlQIMBLPjiwokv08Aa+WmVYoXXWA=";
+    hash = "sha256-3iMOQigJy/FIX5R5Um9pd+V8zRYEl7G0GqTJskRUVBQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.GIT_COMMIT_HASH = finalAttrs.src.rev;
 
-  cargoHash = "sha256-Uqv7LQo85DsF7sp79EGwSFFi8zwJ8IbFsPzPuxduezw=";
+  cargoHash = "sha256-84j22GjIsPJPu9rkb4FX4P+MRc4Y0fzjiCcBdj92xxk=";
   __darwinAllowLocalNetworking = true;
 
   passthru.updateScript = nix-update-script { };
