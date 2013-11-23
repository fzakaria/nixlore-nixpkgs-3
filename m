From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] Make Perl compile on tmpfs in SmartOS
Date: Sat, 23 Nov 2013 23:29:56 +0000
Message-ID: <1270.patch.9f863e53a0ed@nixpkgs.nixlore.dev>
In-Reply-To: <1270@nixpkgs.nixlore.dev>
References: <1270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1270/commits/9f863e53a0ed4f09c0807efff7de8ca0f1b3e544
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/5.16/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index 23a80c63a489..ad14be3d418b 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -75,8 +75,12 @@ stdenv.mkDerivation rec {
   '' + optionalString stdenv.isFreeBSD ''
     cpan/CPANPLUS/t/04_CPANPLUS-Module.t \
     cpan/CPANPLUS/t/20_CPANPLUS-Dist-MM.t \
-  '' + stdenv.lib.optionalString stdenv.isSunOS ''
+  '' + stdenv.lib.optionalString stdenv.isSunOS
+      # locale needs some work...
+      # exec-bit only passes when /tmp is not mounted on tmpfs
+  ''
     lib/locale.t \
+    t/porting/exec-bit.t \
   '' + " ";
 
   postPatch = optionalString (!stdenv.isDarwin) /* this failed on Darwin, no idea why */ ''
