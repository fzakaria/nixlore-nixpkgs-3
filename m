From: =?utf-8?q?V=C3=A4in=C3=B6_J=C3=A4rvel=C3=A4?= <vaino.jarvela@reaktor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] glib-networking: Fix Darwin support
Date: Fri, 23 Feb 2018 19:26:03 +0000
Message-ID: <35419.patch.e9ef15c32206@nixpkgs.nixlore.dev>
In-Reply-To: <35419@nixpkgs.nixlore.dev>
References: <35419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35419/commits/e9ef15c32206864555b39b53465562271c9153c9
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib-networking/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
index 87f3c78a82e8..9336e5bbae91 100644
--- a/pkgs/development/libraries/glib-networking/default.nix
+++ b/pkgs/development/libraries/glib-networking/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = "--with-ca-certificates=/etc/ssl/certs/ca-certificates.crt";
 
+  LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-lintl";
+
   preBuild = ''
     sed -e "s@${glib.out}/lib/gio/modules@$out/lib/gio/modules@g" -i $(find . -name Makefile)
   '';
