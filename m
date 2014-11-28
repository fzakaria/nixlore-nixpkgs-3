From: "Henry Till" <henrytill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] racket: use cairo 1.12.*
Date: Fri, 28 Nov 2014 16:47:24 +0000
Message-ID: <5166.patch.d43ce04b4d36@nixpkgs.nixlore.dev>
In-Reply-To: <5166@nixpkgs.nixlore.dev>
References: <5166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5166/commits/d43ce04b4d36ded26543d55dce179d198eb26a2b
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af0982a7b585..578a0cb4d7e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4126,7 +4126,9 @@ let
 
   qi = callPackage ../development/compilers/qi { };
 
-  racket = callPackage ../development/interpreters/racket { };
+  racket = callPackage ../development/interpreters/racket {
+    cairo = cairo_1_12;
+  };
 
   rakudo = callPackage ../development/interpreters/rakudo { };
 
