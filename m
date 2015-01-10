From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] fontconfig-ultimate: do not replace terminus or proggy fonts
Date: Sat, 10 Jan 2015 15:14:52 +0000
Message-ID: <5690.patch.ccce6171e943@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/ccce6171e943c57a8a2265759edec21844277f27
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig-ultimate/confd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig-ultimate/confd.nix b/pkgs/development/libraries/fontconfig-ultimate/confd.nix
index ce734527162a..e522cead8220 100644
--- a/pkgs/development/libraries/fontconfig-ultimate/confd.nix
+++ b/pkgs/development/libraries/fontconfig-ultimate/confd.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation {
     rm $out/etc/fonts/conf.d/10-base-rendering.conf
 
     # Options controlled by NixOS module
+    rm $out/etc/fonts/conf.d/35-repl-custom.conf
+    rm $out/etc/fonts/conf.d/38-repl-*.conf
     rm $out/etc/fonts/conf.d/82-*.conf
     rm $out/etc/fonts/conf.d/83-*.conf
 
