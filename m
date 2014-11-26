From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] haskell-time-recurrence: fix for new mtl
Date: Wed, 26 Nov 2014 13:14:41 +0000
Message-ID: <5134.patch.0cf91e832f01@nixpkgs.nixlore.dev>
In-Reply-To: <5134@nixpkgs.nixlore.dev>
References: <5134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5134/commits/0cf91e832f017aea6f0d38b35750840125e415ef
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/time-recurrence/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/time-recurrence/default.nix b/pkgs/development/libraries/haskell/time-recurrence/default.nix
index 8f0aa7111515..fafdb552b215 100644
--- a/pkgs/development/libraries/haskell/time-recurrence/default.nix
+++ b/pkgs/development/libraries/haskell/time-recurrence/default.nix
@@ -12,6 +12,7 @@ cabal.mkDerivation (self: {
   testDepends = [
     dataOrdlist HUnit mtl testFramework testFrameworkHunit time
   ];
+  jailbreak = true;
   meta = {
     homepage = "http://github.com/hellertime/time-recurrence";
     description = "Generate recurring dates";
