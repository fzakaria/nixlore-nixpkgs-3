From: "Dylan Simon" <dylan@dylex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: explicitly disable lmdb
Date: Thu, 21 Dec 2017 20:11:40 +0000
Message-ID: <32951.patch.0f881aec23c7@nixpkgs.nixlore.dev>
In-Reply-To: <32951@nixpkgs.nixlore.dev>
References: <32951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32951/commits/0f881aec23c770fb542f05431a7d669feb1172b7
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autodetected by default (so should be disabled) but avoid finding a
broken system version.
---
 pkgs/servers/dns/bind/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index bf7a7266022e..3d8b825cc921 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
     "--without-gssapi"
     "--without-idn"
     "--without-idnlib"
+    "--without-lmdb"
     "--without-pkcs11"
     "--without-purify"
     "--without-python"
