From: =?utf-8?q?V=C3=A4in=C3=B6_J=C3=A4rvel=C3=A4?= <vaino.jarvela@reaktor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] glib-networking: Disable ca-certificates on Darwin
Date: Fri, 23 Feb 2018 19:26:06 +0000
Message-ID: <35419.patch.5291c2079b62@nixpkgs.nixlore.dev>
In-Reply-To: <35419@nixpkgs.nixlore.dev>
References: <35419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35419/commits/5291c2079b6241f7b18c04e9af6fe6d49ef948bf
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS does not have certificates at /etc/ssl/certs. cacerts package
has been deprecated. And there is a long standing issue at
https://github.com/NixOS/nixpkgs/issues/8247 for figuring out how to
handle certificates.

Disabling glib-networking ca-certificates on Darwin removes constant
warnings when opening remote connections.
---
 pkgs/development/libraries/glib-networking/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
index 9336e5bbae91..954e5d1f6b5e 100644
--- a/pkgs/development/libraries/glib-networking/default.nix
+++ b/pkgs/development/libraries/glib-networking/default.nix
@@ -15,7 +15,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ]; # to deal with propagatedBuildInputs
 
-  configureFlags = "--with-ca-certificates=/etc/ssl/certs/ca-certificates.crt";
+  configureFlags = if stdenv.isDarwin then "--without-ca-certificates"
+    else "--with-ca-certificates=/etc/ssl/certs/ca-certificates.crt";
 
   LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-lintl";
 
