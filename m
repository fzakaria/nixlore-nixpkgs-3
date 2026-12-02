From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] mruby: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:21 +0000
Message-ID: <596451.patch.9c2bcd0178db@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/9c2bcd0178dbbfb305d5e5ea394bb950a2c54af6
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/mr/mruby/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mr/mruby/package.nix b/pkgs/by-name/mr/mruby/package.nix
index aa6178a73c1d..380b95ef3abe 100644
--- a/pkgs/by-name/mr/mruby/package.nix
+++ b/pkgs/by-name/mr/mruby/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   checkTarget = "test";
 
   passthru.tests = {
@@ -52,6 +54,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     mainProgram = "mruby";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
