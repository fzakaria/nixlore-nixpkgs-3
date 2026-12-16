From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-meta: 26.11 -> 26.12
Date: Wed, 16 Dec 2026 18:33:44 +0000
Message-ID: <603333.patch.725aad1a9c20@nixpkgs.nixlore.dev>
In-Reply-To: <603333@nixpkgs.nixlore.dev>
References: <603333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603333/commits/725aad1a9c208419620376ce8ae7103f44985c2c
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d7fc087ae310ba3a42a7feafd49073832f24ba81)
---
 pkgs/by-name/ma/mautrix-meta/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 024836a15010..76e90d42fe5d 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -17,8 +17,8 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-meta";
-  version = "26.11";
-  tag = "v0.2611.0";
+  version = "26.12";
+  tag = "v0.2612.0";
 
   subPackages = [
     "cmd/mautrix-meta"
@@ -29,13 +29,13 @@ buildGoModule (finalAttrs: {
     owner = "mautrix";
     repo = "meta";
     inherit (finalAttrs) tag;
-    hash = "sha256-cyA8zi+jrOC6SCRXSb2RNmqpZkpVzXShrHnCCoxPwJs=";
+    hash = "sha256-r3kwDCEwifBGK6xSdthK3o7eTMS5OLgBqGpFvkCYWDQ=";
   };
 
   buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional withGoolm "goolm";
+  tags = lib.optional (!withGoolm) "libolm";
 
-  vendorHash = "sha256-sootqoQ0F6TjYnWYbXws2Nu6puCTA31oEtBN8F7lkQ8=";
+  vendorHash = "sha256-4pUN3cR837PAkehP1OKivibrnfGaD3q/MG9KGgM/mPU=";
 
   ldflags = [
     "-s"
