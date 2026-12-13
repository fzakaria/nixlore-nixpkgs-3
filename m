From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_workout-tracker:_2.12.0_=E2=86=92_3.1.0?=
Date: Sun, 13 Dec 2026 13:59:36 +0000
Message-ID: <601868.patch.bf4ed5685aba@nixpkgs.nixlore.dev>
In-Reply-To: <601868@nixpkgs.nixlore.dev>
References: <601868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601868/commits/bf4ed5685aba1fd8b9918796cbc6ae65771b8538
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workout-tracker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
index a0ac630eee1d..e39442772905 100644
--- a/pkgs/by-name/wo/workout-tracker/package.nix
+++ b/pkgs/by-name/wo/workout-tracker/package.nix
@@ -8,13 +8,13 @@
 }:
 let
   pname = "workout-tracker";
-  version = "2.12.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "workout-tracker";
     tag = "v${version}";
-    hash = "sha256-X7YrWr31NiOZ1Wz7K7PENLgzJE8Us1qrs0GodaBGL30=";
+    hash = "sha256-PK584NzoyqacMPs2lFvcSuPzH064EeUE3GsALOKiI7c=";
   };
 
   assets = buildNpmPackage {
@@ -35,7 +35,7 @@ in
 buildGoModule {
   inherit pname version src;
 
-  vendorHash = "sha256-a9Ni9xOXq7Dq4kUPJdorXF/ocCi6DK5iMFObH6I8hds=";
+  vendorHash = "sha256-AyBe4sKV2oABp3ruHys8s1g/oLY6cvBgM3jNBUaektg=";
 
   postPatch = ''
     rm -r assets
