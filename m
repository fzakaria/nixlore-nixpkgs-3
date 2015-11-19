From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Thu, 19 Nov 2015 14:40:45 +0000
Message-ID: <11152.patch.bef79676302e@nixpkgs.nixlore.dev>
In-Reply-To: <11152@nixpkgs.nixlore.dev>
References: <11152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11152/commits/bef79676302ea3858af4cdf7106f9f0460f66fb7
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qtpass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
index b1ada554514d..50f31e96e30f 100644
--- a/pkgs/applications/misc/qtpass/default.nix
+++ b/pkgs/applications/misc/qtpass/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0c07bd1eb9e5336c0225f891e5b9a9df103f218619cf7ec6311edf654e8db281";
   };
 
-  buildInputs = [ git gnupg makeWrapper pass qt5.base ];
+  buildInputs = [ git gnupg makeWrapper pass qt5.base qt5.tools];
 
   configurePhase = "qmake CONFIG+=release PREFIX=$out DESTDIR=$out";
 
