From: "Souvik Sen" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.FileMap: init at 0.67
Date: Tue, 07 Apr 2020 12:48:35 +0000
Message-ID: <84600.patch.0dd5e9f11a5a@nixpkgs.nixlore.dev>
In-Reply-To: <84600@nixpkgs.nixlore.dev>
References: <84600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84600/commits/0dd5e9f11a5a5a1910d143d88e6b584fc9a1125a
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 682b0447125d..ba26e776b9a4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7205,6 +7205,21 @@ let
     propagatedBuildInputs = [ HTTPDate ];
   };
 
+  FileMap = buildPerlModule rec {
+    pname = "File-Map";
+    version = "0.67";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/L/LE/LEONT/${pname}-${version}.tar.gz";
+      sha256 = "1hpv4aprgypjxjx1kzbjnf6r29a98rw7mndlinixzk62vyz5sy0j";
+    };
+    buildInputs = [ TestFatal TestWarnings ];
+    propagatedBuildInputs = [ PerlIOLayers SubExporterProgressive ];
+    meta = {
+      description = "Memory mapping made simple and safe";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   FileMimeInfo = buildPerlPackage {
     pname = "File-MimeInfo";
     version = "0.29";
@@ -14821,10 +14836,10 @@ let
 
   PerlIOLayers = buildPerlModule rec {
     pname = "PerlIO-Layers";
-    version = "0.011";
+    version = "0.012";
     src = fetchurl {
       url = "mirror://cpan/authors/id/L/LE/LEONT/${pname}-${version}.tar.gz";
-      sha256 = "1d77e164aa5d5d24699a5479a423abdc1b07973fbe5a22d304fef2c560254b42";
+      sha256 = "1psaq3kwlk7g9rxvgsacfjk2mh6cscqf4xl7ggfkzfrnz91aabal";
     };
     meta = {
       description = "Querying your filehandle's capabilities";
