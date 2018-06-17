From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: 1.7.1 -> 1.7.2
Date: Sun, 17 Jun 2018 20:52:59 +0000
Message-ID: <42140.patch.3e4f183e7475@nixpkgs.nixlore.dev>
In-Reply-To: <42140@nixpkgs.nixlore.dev>
References: <42140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42140/commits/3e4f183e747541495db0a473743fcd5e3c195e7c
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses some issues regarding CVE-2018-12356. There is a
annoucement for that version on the password-store ML [1] which goes
into details.

This is more or less a backport of #42049 which couldn't be
cherry-picked due to larger changes in the pass expression.

[1] https://lists.zx2c4.com/pipermail/password-store/2018-June/003308.html
---
 pkgs/tools/security/pass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index ad2afa8ed912..42e50706c344 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -33,12 +33,12 @@ let
   );
 
 in stdenv.mkDerivation rec {
-  version = "1.7.1";
+  version = "1.7.2";
   name    = "password-store-${version}";
 
   src = fetchurl {
     url    = "http://git.zx2c4.com/password-store/snapshot/${name}.tar.xz";
-    sha256 = "0scqkpll2q8jhzcgcsh9kqz0gwdpvynivqjmmbzax2irjfaiklpn";
+    sha256 = "1sl0d7nc85c6c2bmmmyb8rpmn47vhkj831l153mjlkawjvhwas27";
   };
 
   patches = [ ./set-correct-program-name-for-sleep.patch
