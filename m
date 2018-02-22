From: "Sebastian Conybeare" <sebastian@conybeare.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monkeysphere: wrap the monkeysphere executable with the necessary crypto libraries for ssh-proxycommand
Date: Thu, 22 Feb 2018 20:17:49 +0000
Message-ID: <35361.patch.8c5da2713cda@nixpkgs.nixlore.dev>
In-Reply-To: <35361@nixpkgs.nixlore.dev>
References: <35361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35361/commits/8c5da2713cda9e31197e1cd9f4fba20bc32fc239
X-GitHub-Login: sconybeare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/monkeysphere/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/monkeysphere/default.nix b/pkgs/tools/security/monkeysphere/default.nix
index f0d3a870676c..d1266ca495ed 100644
--- a/pkgs/tools/security/monkeysphere/default.nix
+++ b/pkgs/tools/security/monkeysphere/default.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
         CryptOpenSSLRSA
         CryptOpenSSLBignum
       ]}"
+    wrapProgram $out/bin/monkeysphere --prefix PERL5LIB :\
+      "${with perlPackages; stdenv.lib.makePerlPath [
+        CryptOpenSSLRSA
+        CryptOpenSSLBignum
+      ]}"
   '';
 
   meta = with stdenv.lib; {
