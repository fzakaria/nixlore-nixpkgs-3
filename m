From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] openssl: Fix removal of the ssl/misc scripts
Date: Thu, 15 Jan 2015 22:48:05 +0000
Message-ID: <5796.patch.3aee39bb8333@nixpkgs.nixlore.dev>
In-Reply-To: <5796@nixpkgs.nixlore.dev>
References: <5796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5796/commits/3aee39bb83337b586d0be702eb5dababc5f7ef29
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This drops the dependency of $out on Perl.

(cherry picked from commit a5fb18473e4178221e6a7a2264308678bd8234e3)
Signed-off-by: Domen Kožar <domen@dev.si>

Conflicts:
	pkgs/development/libraries/openssl/default.nix
---
 pkgs/development/libraries/openssl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 68ddcb68f475..d475f7ae8331 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -58,6 +58,9 @@ stdenv.mkDerivation {
       if [ -n "$(echo $out/lib/*.so $out/lib/*.dylib)" ]; then
           rm $out/lib/*.a
       fi
+
+      # remove dependency on Perl at runtime
+      rm -rf $out/etc/ssl/misc
     ''; # */
 
   crossAttrs = {
