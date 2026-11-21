From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] php86Extensions.amqp: unmark broken
Date: Sat, 21 Nov 2026 12:32:26 +0000
Message-ID: <591265.patch.dbe322bb523b@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/dbe322bb523b823c80f773c2b82c41f8b2b8eca8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/amqp/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index 2de2f849ccb9..ce679bb22268 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -1,7 +1,6 @@
 {
   buildPecl,
   lib,
-  php,
   rabbitmq-c,
   fetchFromGitHub,
 }:
@@ -22,7 +21,6 @@ buildPecl (finalAttrs: {
   env.AMQP_DIR = rabbitmq-c;
 
   meta = {
-    broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://github.com/php-amqp/php-amqp/releases/tag/v${finalAttrs.version}";
     description = "PHP extension to communicate with any AMQP compliant server";
     license = lib.licenses.php301;
