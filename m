From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-slack: 26.11 -> 26.12
Date: Wed, 16 Dec 2026 18:25:42 +0000
Message-ID: <603326.patch.d53c433dc41b@nixpkgs.nixlore.dev>
In-Reply-To: <603326@nixpkgs.nixlore.dev>
References: <603326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603326/commits/d53c433dc41bffe98b2043a8947daaf8d8a2f5a0
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82e23226741a3a011e7b0309bb26aaadd0a46692)
---
 pkgs/by-name/ma/mautrix-slack/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index 05655aed0ecc..588309f54178 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -16,20 +16,20 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "mautrix-slack";
-  version = "26.11";
-  tag = "v0.2611.0";
+  version = "26.12";
+  tag = "v0.2612.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "slack";
     inherit (finalAttrs) tag;
-    hash = "sha256-g8Tx+dkK+OWqchw1laJC8lInhOQk0d17dr4hwZIAqVQ";
+    hash = "sha256-NCec07xOLcm8CP2N8lHDhskdFWO0hYVrUY+csRZ+uMc=";
   };
 
-  vendorHash = "sha256-1B4e4Ka+IYO1/d0GpGhR85hth3tnPCN7LVuWzyk/x9s=";
+  vendorHash = "sha256-0zCakzqQUvgGI4WjEz3PcgTJlhbSiQZC/+j3liwRa+s=";
 
   buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional withGoolm "goolm";
+  tags = lib.optional (!withGoolm) "libolm";
 
   # These tests call slackBlocksToMatrix with a context that has no user login,
   # but GetMentionedMessageURL unconditionally type-asserts it from the context.
