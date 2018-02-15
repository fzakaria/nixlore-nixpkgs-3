From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] make-bootstrap-tools: glibc -> libcCross
Date: Thu, 15 Feb 2018 23:05:18 +0000
Message-ID: <35021.patch.48314959958a@nixpkgs.nixlore.dev>
In-Reply-To: <35021@nixpkgs.nixlore.dev>
References: <35021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35021/commits/48314959958a6203b0ff4368d8bc9c57d4651933
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index f51a39d5820d..aba6e144b81a 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -5,7 +5,7 @@
 let
   pkgs = import ../../.. { inherit localSystem crossSystem; };
   glibc = if pkgs.hostPlatform != pkgs.buildPlatform
-          then pkgs.glibcCross
+          then pkgs.libcCross
           else pkgs.glibc;
 in with pkgs; rec {
 
