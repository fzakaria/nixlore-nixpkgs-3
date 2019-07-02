From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] Text::Hogan:init at 2.02
Date: Tue, 02 Jul 2019 12:42:57 +0000
Message-ID: <64137.patch.b0ce848ce8f3@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/b0ce848ce8f340c69e5e0109c7abd30d9d6dfb47
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index dd97951ddc8e..acf488e662b1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16641,6 +16641,20 @@ let
       sha256 = "11sj62fynfgwrlgkv5a051cq6yn0pagxqjsz27dxx8phsd4wv706";
     };
   };
+  
+  TextHogan = buildPerlPackage rec {
+    name = "Text-Hogan-2.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/K/KA/KAORU/${name}.tar.gz";
+      sha256 = "a33d7bb8c8c8efd201405750f4fb225d564653e7bc08015bbd7e85ef08fd702c";
+    };
+    buildInputs = [ DataVisitor PathTiny TryTiny YAML ];
+    propagatedBuildInputs = [ Clone TextTrim ];
+    meta = {
+      description = "Text::Hogan - A mustache templating engine statement-for-statement cloned from hogan.js";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
 
   TextIconv = buildPerlPackage {
     name = "Text-Iconv-1.7";
