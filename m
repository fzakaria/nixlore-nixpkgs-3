From: "Jeremy Schlatter" <jeremy@jeremyschlatter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: 1.1.1f -> 1.1.1g
Date: Wed, 22 Apr 2020 00:56:39 +0000
Message-ID: <85740.patch.6aa887185505@nixpkgs.nixlore.dev>
In-Reply-To: <85740@nixpkgs.nixlore.dev>
References: <85740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85740/commits/6aa8871855052c64c0c3a7e1f98626b7555ad3b9
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release fixes a high-severity security issue: CVE-2020-1967

See the security advisory:
https://www.openssl.org/news/secadv/20200421.txt
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index d821a6c8f512..c9e39047be70 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -155,8 +155,8 @@ in {
   };
 
   openssl_1_1 = common {
-    version = "1.1.1f";
-    sha256 = "186c6bfe6ecfba7a5b48c47f8a1673d0f3b0e5ba2e25602dd23b629975da3f35";
+    version = "1.1.1g";
+    sha256 = "ddb04774f1e32f0c49751e21b67216ac87852ceb056b75209af2443400636d46";
     patches = [
       ./1.1/nix-ssl-cert-file.patch
 
