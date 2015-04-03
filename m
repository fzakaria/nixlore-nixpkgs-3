From: "Bruce Adams" <bruce.adams@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update znc from 1.4 to 1.6.0
Date: Fri, 03 Apr 2015 17:17:19 +0000
Message-ID: <7153.patch.b94cec592cea@nixpkgs.nixlore.dev>
In-Reply-To: <7153@nixpkgs.nixlore.dev>
References: <7153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7153/commits/b94cec592ceaab79eaaee72147c845cd58deba38
X-GitHub-Login: bruceadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZNC 1.6.0 includes improved SSL/TLS settings to
prevent POODLE and FREAK attacks.
---
 pkgs/applications/networking/znc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index fdd02aac0b5e..11681cfefd0e 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -7,11 +7,11 @@
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
-  name = "znc-1.4";
+  name = "znc-1.6.0";
 
   src = fetchurl {
     url = "http://znc.in/releases/${name}.tar.gz";
-    sha256 = "0lkv58pq4d5lzcyx8v8anzinx0sx0zw0js4jij13jb8qxp88zsc6";
+    sha256 = "df622aeae34d26193c738dff6499e56ad669ec654484e19623738d84cc80aba7";
   };
 
   buildInputs = [ openssl pkgconfig ]
