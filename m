From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bark-server: 2.4.1 -> 2.4.2
Date: Fri, 01 Jan 2027 03:24:55 +0000
Message-ID: <610035.patch.a538724da4a6@nixpkgs.nixlore.dev>
In-Reply-To: <610035@nixpkgs.nixlore.dev>
References: <610035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610035/commits/a538724da4a6ceadd07f512751204d2b9b7a677f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bark-server/package.nix b/pkgs/by-name/ba/bark-server/package.nix
index fdfc09100f58..f428dee7f03d 100644
--- a/pkgs/by-name/ba/bark-server/package.nix
+++ b/pkgs/by-name/ba/bark-server/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "bark-server";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "Finb";
     repo = "bark-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sqJxb0CkZGYRsqM2B5ihBaW+J/srB/vv9MKLTYOyPYc=";
+    hash = "sha256-p8cHscxhXaoRpyHvGAmY23JjthbwdBouTvIuHKBk7jU=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-9bG2spKX2UTgPenWWNUGOmJLuQFbJE8CgMpKZvLYSHE=";
+  vendorHash = "sha256-kFgf1YuLMEX1JJBgsFoc0buW6fjkOFZBr+mZlyAoscI=";
 
   ldflags = [
     "-s"
