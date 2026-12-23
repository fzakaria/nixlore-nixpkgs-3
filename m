From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/47] krew: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:38 +0000
Message-ID: <606552.patch.504a553e7baf@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/504a553e7bafdfaa14e1ae83aa5efab76751d49e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krew/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/krew/package.nix b/pkgs/by-name/kr/krew/package.nix
index 314c6366fa50..b14a04fe9d8b 100644
--- a/pkgs/by-name/kr/krew/package.nix
+++ b/pkgs/by-name/kr/krew/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X=sigs.k8s.io/krew/internal/version.gitCommit=$(<.git_head)"
+    ldflags+=("-X=sigs.k8s.io/krew/internal/version.gitCommit=$(<.git_head)")
   '';
 
   postFixup = ''
@@ -53,6 +53,8 @@ buildGoModule (finalAttrs: {
   versionCheckKeepEnvironment = [ "HOME" ];
   versionCheckProgramArg = "version";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Package manager for kubectl plugins";
     mainProgram = "krew";
