From: "Alexander V. Nikolaev" <avn@daemon.hole.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Rename ccgo back to gccgo
Date: Fri, 27 Mar 2015 20:27:43 +0000
Message-ID: <7038.patch.3311513df60a@nixpkgs.nixlore.dev>
In-Reply-To: <7038@nixpkgs.nixlore.dev>
References: <7038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7038/commits/3311513df60a421903c0dbabc27b5ce10b827268
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is result of typo, introduced in 48f63c2f.
---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index df43da58e3ec..f6826c837ca1 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -211,7 +211,7 @@ stdenv.mkDerivation {
     ''
 
     + optionalString cc.langGo or false ''
-      wrap ccgo ${./cc-wrapper.sh} $ccPath/gccgo
+      wrap gccgo ${./cc-wrapper.sh} $ccPath/gccgo
     ''
 
     + optionalString cc.langAda or false ''
