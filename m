From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/47] witr: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:31:01 +0000
Message-ID: <606552.patch.7855f4c1a3e6@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/7855f4c1a3e656eff974cd926bd755fafe66b970
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witr/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/witr/package.nix b/pkgs/by-name/wi/witr/package.nix
index cb7881a05013..4e420c622bf1 100644
--- a/pkgs/by-name/wi/witr/package.nix
+++ b/pkgs/by-name/wi/witr/package.nix
@@ -31,8 +31,8 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X=github.com/pranshuparmar/witr/internal/version.Commit=$(cat COMMIT)"
-    ldflags+=" -X=github.com/pranshuparmar/witr/internal/version.BuildDate=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X=github.com/pranshuparmar/witr/internal/version.Commit=$(cat COMMIT)")
+    ldflags+=("-X=github.com/pranshuparmar/witr/internal/version.BuildDate=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   nativeBuildInputs = [ installShellFiles ];
@@ -45,6 +45,8 @@ buildGoModule (finalAttrs: {
     installManPage docs/cli/witr.1
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Command-line tool to find out why processes are running";
     homepage = "https://github.com/pranshuparmar/witr";
