From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcaca: enable structuredAttrs
Date: Mon, 28 Dec 2026 22:51:10 +0000
Message-ID: <608701.patch.d5d38d9619d7@nixpkgs.nixlore.dev>
In-Reply-To: <608701@nixpkgs.nixlore.dev>
References: <608701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608701/commits/d5d38d9619d765b71f48b092d7eba1d5c7dcbee2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
