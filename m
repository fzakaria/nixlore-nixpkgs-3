From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 3.7.16 -> 3.7.23
Date: Thu, 17 Dec 2026 21:02:05 +0000
Message-ID: <603925.patch.fa45ce04acb4@nixpkgs.nixlore.dev>
In-Reply-To: <603925@nixpkgs.nixlore.dev>
References: <603925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603925/commits/fa45ce04acb4e2ffd875762f236b28ccca68b2e4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/traefik/traefik/releases/tag/v3.7.23
---
 pkgs/by-name/tr/traefik/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 4fbf64b795a4..155c2c058fd6 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   fetchzip,
-  buildGo126Module,
+  buildGo127Module,
   nixosTests,
   nix-update-script,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "traefik";
-  version = "3.7.16";
+  version = "3.7.23";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-gEVtpTABX8SN0ffWp9k4LXRm5mftuiDgDEDsFYSKE7U=";
+    hash = "sha256-a/iY+r4CAszyCOx4krf8y/Jhl2b1IxmImXXoITbzUxw=";
     stripRoot = false;
   };
 
-  vendorHash = "sha256-3Xt2HSx2XfNSnVMi9sNmcFmTO9hZrSQv6Ilh7eRuaE0=";
+  vendorHash = "sha256-uEzCKmdp1qPyqTkmRZqg5uJ+KBJGxW0o7b70nnNXzOk=";
 
   proxyVendor = true;
 
