From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] LDFLAGS hack is only required for SmartOS builds
Date: Mon, 16 Nov 2015 16:26:25 +0000
Message-ID: <11067.patch.62ff7367d533@nixpkgs.nixlore.dev>
In-Reply-To: <11067@nixpkgs.nixlore.dev>
References: <11067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11067/commits/62ff7367d533da02b92427997f5d2beb525fd61a
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/w3m/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
index c9d8f626c8c6..32deafffe907 100644
--- a/pkgs/applications/networking/browsers/w3m/default.nix
+++ b/pkgs/applications/networking/browsers/w3m/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     sha256 = "1qx9f0kprf92r1wxl3sacykla0g04qsi0idypzz24b7xy9ix5579";
   };
 
-  NIX_LDFLAGS = "-lsocket -lnsl";
+  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isSunOS "-lsocket -lnsl";
 
   patches = [ ./glibc214.patch ]
     # Patch for the newer unstable boehm-gc 7.2alpha. Not all platforms use that
