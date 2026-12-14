From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nilaway: cleanup
Date: Mon, 14 Dec 2026 13:30:17 +0000
Message-ID: <602321.patch.40e575ef4515@nixpkgs.nixlore.dev>
In-Reply-To: <602321@nixpkgs.nixlore.dev>
References: <602321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602321/commits/40e575ef4515bdfafc09c761b0955856cad1507c
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-s` now implies `-w` for go builds.
Also enable `__structuredAttrs`.

(cherry picked from commit 0078d281c4011a737534a0b90e2cb84d0296ef03)
---
 pkgs/by-name/ni/nilaway/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nilaway/package.nix b/pkgs/by-name/ni/nilaway/package.nix
index f4162af1f834..adb76afee104 100644
--- a/pkgs/by-name/ni/nilaway/package.nix
+++ b/pkgs/by-name/ni/nilaway/package.nix
@@ -8,6 +8,8 @@ buildGoModule {
   pname = "nilaway";
   version = "0-unstable-2025-03-07";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "uber-go";
     repo = "nilaway";
@@ -22,7 +24,6 @@ buildGoModule {
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
   preCheck = ''
