From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] libcaca: enable structuredAttrs
Date: Thu, 31 Dec 2026 11:25:49 +0000
Message-ID: <609787.patch.d5d38d9619d7@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/d5d38d9619d765b71f48b092d7eba1d5c7dcbee2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112549.r3ieBMCE5IRVnXIv4yJO5H2mI0XSXh4zdN7z3HO3XEE@z>

---
 pkgs/by-name/li/libcaca/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcaca/package.nix b/pkgs/by-name/li/libcaca/package.nix
index aa87eaae3377..4101a095ee19 100644
--- a/pkgs/by-name/li/libcaca/package.nix
+++ b/pkgs/by-name/li/libcaca/package.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv $bin/bin/caca-config $dev/bin/caca-config
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://caca.zoy.org/wiki/libcaca";
     description = "Graphics library that outputs text instead of pixels";
