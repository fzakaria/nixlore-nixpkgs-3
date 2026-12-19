From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanban: 0.9.0 -> 0.14.0
Date: Sat, 19 Dec 2026 23:04:47 +0000
Message-ID: <604843.patch.145e000777ed@nixpkgs.nixlore.dev>
In-Reply-To: <604843@nixpkgs.nixlore.dev>
References: <604843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604843/commits/145e000777ed930c89ee23db9e0319dd7e2d0356
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanban/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index 715479eac2c5..7fbe401031f3 100644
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
 
   passthru.updateScript = nix-update-script { };
 
