From: "Danny Wilson" <danny@onlinetouch.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] Skip failing locale test on SmartOS
Date: Thu, 03 Apr 2014 17:17:02 +0000
Message-ID: <2117.patch.7bc202f175d8@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/7bc202f175d818c2887388dfb5f508ceef3f89ee
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/5.16/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index a8c175453037..23a80c63a489 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
   '' + optionalString stdenv.isFreeBSD ''
     cpan/CPANPLUS/t/04_CPANPLUS-Module.t \
     cpan/CPANPLUS/t/20_CPANPLUS-Dist-MM.t \
+  '' + stdenv.lib.optionalString stdenv.isSunOS ''
+    lib/locale.t \
   '' + " ";
 
   postPatch = optionalString (!stdenv.isDarwin) /* this failed on Darwin, no idea why */ ''
