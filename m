From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] Try::Tiny::ByClass:init at 0.01
Date: Tue, 02 Jul 2019 12:42:59 +0000
Message-ID: <64137.patch.23c35ca58d12@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/23c35ca58d12946ed25b4a60fc9bbf517aff35ef
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c0181609b58e..f5369ae8499a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17324,7 +17324,18 @@ let
     };
   };
   
-  
+  TryTinyByClass = buildPerlPackage rec {
+    name = "Try-Tiny-ByClass-0.01";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MAUKE/${name}.tar.gz";
+      sha256 = "038e4ef529295f269c280fef999a5e4db9156942f091ac3cad769b1e4570f146";
+    };
+    propagatedBuildInputs = [ DispatchClass TryTiny ];
+    meta = {
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   Twiggy = buildPerlPackage rec {
      name = "Twiggy-0.1025";
      src = fetchurl {
