From: "Jude Taylor" <me@jude.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] remove debugging from perl 5.16
Date: Sat, 21 Nov 2015 19:18:03 +0000
Message-ID: <11192.patch.4a64687737cb@nixpkgs.nixlore.dev>
In-Reply-To: <11192@nixpkgs.nixlore.dev>
References: <11192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11192/commits/4a64687737cbe9deee23d15b431c8a70c804257e
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/5.16/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index 8a89d97a100e..568025edfd4c 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -33,8 +33,6 @@ stdenv.mkDerivation rec {
     pwd="$(type -P pwd)"
     substituteInPlace dist/Cwd/Cwd.pm \
       --replace "pwd_cmd = 'pwd'" "pwd_cmd = '$pwd'"
-    grep -R /bin/pwd .
-    exit 1
   '';
 
   # Build a thread-safe Perl with a dynamic libperls.o.  We need the
