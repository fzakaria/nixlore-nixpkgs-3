From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] perlPackages: add Text-CSV_XS-1.16
Date: Mon, 20 Apr 2015 22:04:10 +0000
Message-ID: <7492.patch.1a94cacd5446@nixpkgs.nixlore.dev>
In-Reply-To: <7492@nixpkgs.nixlore.dev>
References: <7492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7492/commits/1a94cacd5446342b292d46a807beda7a778948da
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 17551f7e2896..7d4b14aa651c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9791,6 +9791,15 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TextCSV_XS = buildPerlPackage rec {
+    name = "Text-CSV_XS-1.16";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/H/HM/HMBRAND/${name}.tgz";
+      sha256 = "1cf3kfciw07bqbr92s9l516bqv0vcc07f5ckii2b6r3yaaf3zpyw";
+    };
+    buildInputs = [ TestMore ];
+  };
+
   TextDiff = buildPerlPackage {
     name = "Text-Diff-1.41";
     src = fetchurl {
