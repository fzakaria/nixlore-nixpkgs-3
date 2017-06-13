From: "Ekaterina Vaartis" <TyanNN@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.ApacheSizeLimit: init at 0.97
Date: Tue, 13 Jun 2017 10:27:33 +0000
Message-ID: <26546.patch.4c842ab70bc0@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546/commits/4c842ab70bc0442f1d1305095bff5aaa467010db
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2282cdc2f32a..f6b3872c173a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -223,6 +223,15 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  ApacheSizeLimit = buildPerlPackage rec {
+      name = "Apache-SizeLimit-0.97";
+      src = fetchurl {
+          url = "http://search.cpan.org/CPAN/authors/id/P/PH/PHRED/${name}.tar.gz";
+          sha256 = "484fdfbd82833918c30347ffc4fcfe61b139b5a3a05d9919effb786ce264d636";
+      };
+      buildInputs = [ mod_perl2 ];
+  };
+
   ApacheTest = buildPerlPackage {
     name = "Apache-Test-1.38";
     src = fetchurl {
