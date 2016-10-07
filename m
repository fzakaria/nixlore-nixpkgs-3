From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] fix merge
Date: Fri, 07 Oct 2016 08:54:29 +0000
Message-ID: <19319.patch.dce30587dcb7@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/dce30587dcb7e442a8340c175f0d3d489f994404
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openldap/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index e6f3390ce4fa..8d1d54c85058 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation rec {
   #    Delete these to let patchelf discover the right path instead.
   #    FIXME: that one can be removed when https://github.com/NixOS/patchelf/pull/98
   #    is in Nixpkgs patchelf.
->>>>>>> upstream/master
   preFixup = ''
     sed -e 's,-lsasl2,-L${cyrus_sasl.out}/lib -lsasl2,' \
         -e 's,-lssl,-L${openssl.out}/lib -lssl,' \
