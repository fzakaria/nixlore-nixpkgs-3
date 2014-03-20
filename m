From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] duo_unix: disable lib64 directories
Date: Thu, 20 Mar 2014 19:06:31 +0000
Message-ID: <1993.patch.529fdedf05b0@nixpkgs.nixlore.dev>
In-Reply-To: <1993@nixpkgs.nixlore.dev>
References: <1993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1993/commits/529fdedf05b0a4b6d063f412ba1a4ca4d6a48275
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/tools/security/duo-unix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/duo-unix/default.nix b/pkgs/tools/security/duo-unix/default.nix
index 2070150a32e7..078e7cc06e0b 100644
--- a/pkgs/tools/security/duo-unix/default.nix
+++ b/pkgs/tools/security/duo-unix/default.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
       "--prefix=$(out)"
       "--sysconfdir=$(out)/etc/duo"
       "--with-openssl=${openssl}"
+      "--enable-lib64=no"
     ];
 
   meta = {
