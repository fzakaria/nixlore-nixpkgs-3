From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picocrypt-ng: 2.18 -> 3.0
Date: Tue, 15 Dec 2026 00:08:24 +0000
Message-ID: <602576.patch.b1025fdc11d6@nixpkgs.nixlore.dev>
In-Reply-To: <602576@nixpkgs.nixlore.dev>
References: <602576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602576/commits/b1025fdc11d6e7cf68d6b88866269ee00d420779
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Picocrypt-NG/Picocrypt-NG/releases/tag/3.0
Diff: https://github.com/Picocrypt-NG/Picocrypt-NG/compare/2.18...3.0

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/pi/picocrypt-ng/package.nix | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pi/picocrypt-ng/package.nix b/pkgs/by-name/pi/picocrypt-ng/package.nix
index 026dbbad8989..709b89d61cfe 100644
--- a/pkgs/by-name/pi/picocrypt-ng/package.nix
+++ b/pkgs/by-name/pi/picocrypt-ng/package.nix
@@ -16,19 +16,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "picocrypt-ng";
-  version = "2.18";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "Picocrypt-NG";
     repo = "Picocrypt-NG";
-    # Rewritten git history many times
-    rev = "3261587f8b10471a6ed3c5ad132ada0f7c06e4cf";
-    hash = "sha256-wjoYh6XWV4lJpSr9GQwPnlKGkbFH0YJOp1xVZJb5uOY=";
+    tag = finalAttrs.version;
+    hash = "sha256-6h8T4BURZFDnuXA0CYju33tffJIz5bu54A/aeQTBpmQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
-  vendorHash = "sha256-pbldRarOQ44bE4FPUSHvk2Qk4WQ0zKU0Hd75E717mLI=";
+  vendorHash = "sha256-mApTG0o2KlS00PPHnmnuwA134T+C8n6twxz5ujcRKTY=";
 
   ldflags = [
     "-s"
@@ -51,15 +50,8 @@ buildGoModule (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # git ls-files doesn't work as source is not a git repo
-  checkFlags =
-    let
-      skippedTests = [
-        "TestOldVersionLiteralsAreAllowlisted"
-        "TestLinuxAppIdentityContract"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+  # Most tests rely on meminfo inside the sandbox which isn't available
+  doCheck = false;
 
   env.CGO_ENABLED = 1;
 
