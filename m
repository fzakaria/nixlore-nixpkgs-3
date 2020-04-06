From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/52] python2.pkgs.cryptography: fixup build of dependants
Date: Mon, 06 Apr 2020 06:55:56 +0000
Message-ID: <84442.patch.312e9037f49b@nixpkgs.nixlore.dev>
In-Reply-To: <84442@nixpkgs.nixlore.dev>
References: <84442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84442/commits/312e9037f49bf0b163d071dc68fe76c2b5d77319
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... most notably fix pyopenssl.  I can't say I really understand this,
but the commit seems safe enough.
---
 pkgs/development/python-modules/cryptography/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 22f647b216d5..9b14f4a6fc7d 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -17,6 +17,7 @@
 , iso8601
 , pytz
 , hypothesis
+, enum34
 }:
 
 buildPythonPackage rec {
@@ -36,7 +37,7 @@ buildPythonPackage rec {
     packaging
     six
   ] ++ stdenv.lib.optional (!isPyPy) cffi
-  ++ stdenv.lib.optionals isPy27 [ ipaddress ];
+  ++ stdenv.lib.optionals isPy27 [ ipaddress enum34 ];
 
   checkInputs = [
     cryptography_vectors
