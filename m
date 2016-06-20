From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tk: propagate dependency on tcl & libXft
Date: Mon, 20 Jun 2016 10:09:22 +0000
Message-ID: <16358.patch.6145b6b7d644@nixpkgs.nixlore.dev>
In-Reply-To: <16358@nixpkgs.nixlore.dev>
References: <16358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16358/commits/6145b6b7d644139dd551cea36a0bce1580baa971
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tk/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index c3bab0b2f868..934bfa6a9e94 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -17,9 +17,11 @@ stdenv.mkDerivation {
     "--with-tcl=${tcl}/lib"
   ];
 
-  buildInputs = [ pkgconfig tcl libXft ]
+  buildInputs = [ pkgconfig ]
     ++ stdenv.lib.optional stdenv.isDarwin fontconfig;
 
+  propagatedBuildInputs = [ tcl libXft ];
+
   NIX_CFLAGS_LINK = if stdenv.isDarwin then "-lfontconfig" else null;
 
   inherit tcl;
