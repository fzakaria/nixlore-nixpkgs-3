From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@polytechnique.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml_4_02 : Fix src
Date: Fri, 23 Sep 2016 20:02:35 +0000
Message-ID: <18893.patch.acc608d88ed4@nixpkgs.nixlore.dev>
In-Reply-To: <18893@nixpkgs.nixlore.dev>
References: <18893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18893/commits/acc608d88ed4248c492c0631c65bfda6330ee01e
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 #08b85f5f9917cad7 introduced a wrong src url for ocaml 4.02 (and thus
  broke a lot of stuff),
  This restores the correct url.
---
 pkgs/development/compilers/ocaml/4.02.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ocaml/4.02.nix b/pkgs/development/compilers/ocaml/4.02.nix
index 5ea494f53b35..9ac53f567909 100644
--- a/pkgs/development/compilers/ocaml/4.02.nix
+++ b/pkgs/development/compilers/ocaml/4.02.nix
@@ -1,7 +1,7 @@
 import ./generic.nix rec {
   major_version = "4";
   minor_version = "02";
-  patch_version = "0";
+  patch_version = "3";
   patches = [ ./ocamlbuild.patch ];
   sha256 = "1qwwvy8nzd87hk8rd9sm667nppakiapnx4ypdwcrlnav2dz6kil3";
 }
