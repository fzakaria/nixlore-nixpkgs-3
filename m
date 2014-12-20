From: "8573" <8573dd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Unison: Use HTTPS, not HTTP
Date: Sat, 20 Dec 2014 20:10:40 +0000
Message-ID: <5417.patch.a0e131ebeb73@nixpkgs.nixlore.dev>
In-Reply-To: <5417@nixpkgs.nixlore.dev>
References: <5417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5417/commits/a0e131ebeb73dbe8fd85c764058057ad85be1b57
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit changes the URLs in
`pkgs/applications/networking/sync/unison/default.nix` to use HTTPS,
rather than HTTP.

These URLs refer to the following domains:

  - `www.seas.upenn.edu`, which uses a HTTPS certificate issued by
    “COMODO Extended Validation Secure Server CA”, and
  - `www.cis.upenn.edu`, which uses a HTTPS certificate issued by
    “InCommon RSA Server CA”.
---
 pkgs/applications/networking/sync/unison/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index 4ac5e8300ca8..7cab43d06f38 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation (rec {
 
   name = "unison-2.40.102";
   src = fetchurl {
-    url = "http://www.seas.upenn.edu/~bcpierce/unison/download/releases/stable/${name}.tar.gz";
+    url = "https://www.seas.upenn.edu/~bcpierce/unison/download/releases/stable/${name}.tar.gz";
     sha256 = "0m78q5vnsric1virvkmxxx32ipaq0cnj0kbirdbg36395gq94jix";
   };
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation (rec {
   dontStrip = !ocaml.nativeCompilers;
 
   meta = {
-    homepage = http://www.cis.upenn.edu/~bcpierce/unison/;
+    homepage = https://www.cis.upenn.edu/~bcpierce/unison/;
     description = "Bidirectional file synchronizer";
     license = stdenv.lib.licenses.gpl3Plus;
     maintainers = with stdenv.lib.maintainers; [viric];
