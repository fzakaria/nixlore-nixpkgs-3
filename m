From: "Pjotr Prins" <pjotr.public01@thebird.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] The Perl Net::Ping tests fail on my user land builds
Date: Sun, 09 Mar 2014 10:20:55 +0000
Message-ID: <1905.patch.f04334162b31@nixpkgs.nixlore.dev>
In-Reply-To: <1905@nixpkgs.nixlore.dev>
References: <1905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1905/commits/f04334162b31bf2597b5d5a19b8095d3275a2032
X-GitHub-Login: pjotrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/5.16/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index a8c175453037..5396dfa7c8bd 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
   testsToSkip = ''
     lib/Net/hostent.t \
     dist/IO/t/{io_multihomed.t,io_sock.t} \
+    dist/Net-Ping/t/*.t \
     t/porting/{maintainers.t,regen.t} \
     cpan/Socket/t/get{name,addr}info.t \
   '' + optionalString stdenv.isFreeBSD ''
