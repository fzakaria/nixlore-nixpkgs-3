From: "Pjotr Prins" <pjotr.public01@thebird.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Another Perl test that insists on failing on my setup
Date: Sun, 09 Mar 2014 10:20:56 +0000
Message-ID: <1905.patch.0028784b0577@nixpkgs.nixlore.dev>
In-Reply-To: <1905@nixpkgs.nixlore.dev>
References: <1905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1905/commits/0028784b0577213bced113718634fa6193379a6b
X-GitHub-Login: pjotrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/5.16/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index 5396dfa7c8bd..bbd9e003b2c7 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation rec {
     lib/Net/hostent.t \
     dist/IO/t/{io_multihomed.t,io_sock.t} \
     dist/Net-Ping/t/*.t \
+    cpan/autodie/t/truncate.t \
     t/porting/{maintainers.t,regen.t} \
     cpan/Socket/t/get{name,addr}info.t \
   '' + optionalString stdenv.isFreeBSD ''
