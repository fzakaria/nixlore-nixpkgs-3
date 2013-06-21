From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php53-xdebug: add expression
Date: Fri, 21 Jun 2013 05:12:43 +0000
Message-ID: <661.patch.d195372ebacb@nixpkgs.nixlore.dev>
In-Reply-To: <661@nixpkgs.nixlore.dev>
References: <661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/661/commits/d195372ebacb660f640e71bf16145e11ba307dcb
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6316f0a75570..9bcfd7ba145f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3009,7 +3009,11 @@ let
 
   php_xcache = callPackage ../development/libraries/php-xcache { };
 
-  phpXdebug = callPackage ../development/interpreters/php-xdebug { };
+  phpXdebug_5_3 = callPackage ../development/interpreters/php-xdebug {
+    php = php53;
+  };
+  phpXdebug_5_4 = callPackage ../development/interpreters/php-xdebug { };
+  phpXdebug = phpXdebug_5_4;
 
   picolisp = callPackage ../development/interpreters/picolisp {};
 
