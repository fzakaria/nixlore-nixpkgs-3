From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtbitcointrader: add {pre,post}Configure to fix build
Date: Tue, 26 Jul 2016 09:45:11 +0000
Message-ID: <17269.patch.4683b2f3517c@nixpkgs.nixlore.dev>
In-Reply-To: <17269@nixpkgs.nixlore.dev>
References: <17269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17269/commits/4683b2f3517c83bd30367bf3736d6a57380837ec
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qtbitcointrader/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/qtbitcointrader/default.nix b/pkgs/applications/misc/qtbitcointrader/default.nix
index a8613f917ebf..3a2ec62222f0 100644
--- a/pkgs/applications/misc/qtbitcointrader/default.nix
+++ b/pkgs/applications/misc/qtbitcointrader/default.nix
@@ -16,11 +16,13 @@ stdenv.mkDerivation {
   postUnpack = "sourceRoot=\${sourceRoot}/src";
 
   configurePhase = ''
+    runHook preConfigure
     qmake $qmakeFlags \
       PREFIX=$out \
       DESKTOPDIR=$out/share/applications \
       ICONDIR=$out/share/pixmaps \
       QtBitcoinTrader_Desktop.pro
+    runHook postConfigure
   '';
 
   meta = with stdenv.lib;
