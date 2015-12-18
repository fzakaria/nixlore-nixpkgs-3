From: "leenaars" <michiel.ml@nlnet.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Restricting to Linux, rest is not yet tested.
Date: Fri, 18 Dec 2015 00:26:01 +0000
Message-ID: <11800.patch.33984dc057c0@nixpkgs.nixlore.dev>
In-Reply-To: <11800@nixpkgs.nixlore.dev>
References: <11800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11800/commits/33984dc057c0205eefb9cccbc6baf9b921092e01
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/softhsm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/softhsm/default.nix b/pkgs/tools/security/softhsm/default.nix
index ca5431a1d4fd..f30181e93ba4 100644
--- a/pkgs/tools/security/softhsm/default.nix
+++ b/pkgs/tools/security/softhsm/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     description = "cryptographic store accessible through a PKCS #11 interface";
     license = stdenv.lib.licenses.bsd;
     maintainers = with stdenv.lib.maintainers; [];
-    platforms = with stdenv.lib.platforms; linux; 
+    platforms = with stdenv.lib.platforms.linux; 
   };
 }
