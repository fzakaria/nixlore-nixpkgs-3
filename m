From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/85] perl: fix bad syntax in FreeBSD commit
Date: Thu, 04 Apr 2013 13:58:40 +0000
Message-ID: <444.patch.2660b9115fc2@nixpkgs.nixlore.dev>
In-Reply-To: <444@nixpkgs.nixlore.dev>
References: <444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444/commits/2660b9115fc254b32a8eaa927f87ff8195d1dec7
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/5.16/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index 62873f7b57ac..de2839e82edf 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -68,8 +68,8 @@ stdenv.mkDerivation rec {
     t/porting/{maintainers.t,regen.t} \
     cpan/Socket/t/getnameinfo.t \
   '' + stdenv.lib.optionalString (stdenv.isFreeBSD) ''
-    cpan/CPANPLUS/t/04_CPANPLUS-Module.t
-    cpan/CPANPLUS/t/20_CPANPLUS-Dist-MM.t
+    cpan/CPANPLUS/t/04_CPANPLUS-Module.t \
+    cpan/CPANPLUS/t/20_CPANPLUS-Dist-MM.t \
   '' + " ";
   postPatch = ''
     for test in ${testsToSkip}; do
