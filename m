From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Tue, 26 Jan 2016 11:36:10 +0000
Message-ID: <12624.patch.c05532d822d9@nixpkgs.nixlore.dev>
In-Reply-To: <12624@nixpkgs.nixlore.dev>
References: <12624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12624/commits/c05532d822d96f02391ae14ca7958123c656eea5
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added qtsvg dependency
---
 pkgs/applications/misc/qtpass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
index c3080975f0b2..fcb781433d7e 100644
--- a/pkgs/applications/misc/qtpass/default.nix
+++ b/pkgs/applications/misc/qtpass/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "60b458062f54184057e55dbd9c93958a8bf845244ffd70b9cb31bf58697f0dc6";
   };
 
-  buildInputs = [ git gnupg makeWrapper pass qtbase qttools ];
+  buildInputs = [ git gnupg makeWrapper pass qtbase qttools qtsvg ];
 
   configurePhase = "qmake CONFIG+=release PREFIX=$out DESTDIR=$out";
 
