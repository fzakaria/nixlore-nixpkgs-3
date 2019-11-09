From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] perlPackages.AlienWxWidgets: support GTK3
Date: Sat, 09 Nov 2019 23:19:27 +0000
Message-ID: <73145.patch.cf47265d51e9@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145/commits/cf47265d51e9362ad0b824d543102113e193aa1a
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9b9eb3ff230a..2ada36388e15 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -250,8 +250,11 @@ let
       url = mirror://cpan/authors/id/M/MD/MDOOTSON/Alien-wxWidgets-0.69.tar.gz;
       sha256 = "0jg2dmkzhj03f6b0vmv597yryfw9cclsdn9ynvvlrzzgpd5lw8jk";
     };
-    propagatedBuildInputs = [ pkgs.pkgconfig pkgs.gtk2 pkgs.wxGTK30 ModulePluggable ];
-    buildInputs = [ LWPProtocolHttps ];
+    # Don't try to find GTK2
+    AUTOMATED_TESTING = false;
+    nativeBuildInputs = [ pkgs.pkgconfig ];
+    propagatedBuildInputs = [ ModulePluggable ];
+    buildInputs = [ pkgs.wxGTK30 LWPProtocolHttps ];
   };
 
   AnyEvent = buildPerlPackage {
