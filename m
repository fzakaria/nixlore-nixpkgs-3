From: "Michael Brantley" <limeytexan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.PkgConfig: init at 0.19026
Date: Mon, 12 Mar 2018 12:26:17 +0000
Message-ID: <36859.patch.dd9049ecb9d2@nixpkgs.nixlore.dev>
In-Reply-To: <36859@nixpkgs.nixlore.dev>
References: <36859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36859/commits/dd9049ecb9d259b81752c1a625d5bcffb1161e33
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2a194be8da49..29ab345a4353 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11226,6 +11226,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  PkgConfig = buildPerlPackage rec {
+    name = "PkgConfig-0.19026";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PL/PLICEASE/PkgConfig-0.19026.tar.gz";
+      sha256 = "0b4jgsxs85r04dxb8mv9ypd1wdjigr5ryxzsq823xncxs8sfkdjw";
+    };
+    meta = {
+      maintainers = [ maintainers.limeytexan ];
+      description = "Pure-Perl Core-Only replacement for pkg-config";
+      license = stdenv.lib.licenses.free; # Same as Perl
+    };
+  };
+
   Plack = buildPerlPackage rec {
     name = "Plack-1.0039";
     src = fetchurl {
