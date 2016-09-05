From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: fix 'man -H' not finding groff
Date: Mon, 05 Sep 2016 23:37:26 +0000
Message-ID: <18333.c244821746@nixpkgs.nixlore.dev>
In-Reply-To: <18333@nixpkgs.nixlore.dev>
References: <18333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18333#issuecomment-244821746
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh this looks like an upstream bug in the configure script to me.

But since the project uses autotools, we can simple set the environment variable and let auto-magic do the substitution for us:
```
From: Alexander Ried <ried@mytum.de>
Date: Tue, 6 Sep 2016 01:31:50 +0200
Subject: [PATCH] man-db: set troff command correctly
---
 pkgs/tools/misc/man-db/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 21ce528..9724278 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {

   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ libpipeline db groff ];
+  troff="${groff}/bin/groff";

   configureFlags = [
     "--disable-setuid"
-- 
```
