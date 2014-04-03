From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] Merge #1905: perl: disable tests that involve networking
Date: Thu, 03 Apr 2014 14:41:45 +0000
Message-ID: <2116.patch.1046b4ccabde@nixpkgs.nixlore.dev>
In-Reply-To: <2116@nixpkgs.nixlore.dev>
References: <2116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2116/commits/1046b4ccabdef4313520fb41be627232ffa44fc0
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the branch not to include newer changes from master.
---
 pkgs/development/interpreters/perl/5.16/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index a8c175453037..bbd9e003b2c7 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -70,6 +70,8 @@ stdenv.mkDerivation rec {
   testsToSkip = ''
     lib/Net/hostent.t \
     dist/IO/t/{io_multihomed.t,io_sock.t} \
+    dist/Net-Ping/t/*.t \
+    cpan/autodie/t/truncate.t \
     t/porting/{maintainers.t,regen.t} \
     cpan/Socket/t/get{name,addr}info.t \
   '' + optionalString stdenv.isFreeBSD ''
