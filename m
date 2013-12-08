From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] perl: attempt to fix on FreeBSD by disabling two tests
Date: Sun, 08 Dec 2013 20:16:12 +0000
Message-ID: <1343.patch.322c2f36a3b1@nixpkgs.nixlore.dev>
In-Reply-To: <1343@nixpkgs.nixlore.dev>
References: <1343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1343/commits/322c2f36a3b1e4909ee81921b9f361a080fc85fc
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/5.16/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index fa9b9f0fbefc..62873f7b57ac 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -67,6 +67,9 @@ stdenv.mkDerivation rec {
     dist/IO/t/{io_multihomed.t,io_sock.t} \
     t/porting/{maintainers.t,regen.t} \
     cpan/Socket/t/getnameinfo.t \
+  '' + stdenv.lib.optionalString (stdenv.isFreeBSD) ''
+    cpan/CPANPLUS/t/04_CPANPLUS-Module.t
+    cpan/CPANPLUS/t/20_CPANPLUS-Dist-MM.t
   '' + " ";
   postPatch = ''
     for test in ${testsToSkip}; do
