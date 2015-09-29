From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs: init go-ethereum at 1.1.3
Date: Tue, 29 Sep 2015 23:02:34 +0000
Message-ID: <10146.patch.9007a6a6ecbc@nixpkgs.nixlore.dev>
In-Reply-To: <10146@nixpkgs.nixlore.dev>
References: <10146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10146/commits/9007a6a6ecbc942cb30b1083da00426e5dc43ce1
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 2bf0a96a5aa1..5838e6dc54bb 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -1108,6 +1108,28 @@ let
     propagatedBuildInputs = [ ugorji.go ];
   };
 
+  go-ethereum = buildGoPackage rec {
+    rev = "v1.1.3";
+    name = "go-ethereum-${rev}";
+    goPackagePath = "github.com/ethereum/go-ethereum";
+
+    src = fetchFromGitHub {
+      owner = "ethereum";
+      repo = "go-ethereum";
+      sha256 = "1afj9p0bg8b88pzngi7dm86q4rdp3byxs49pd6i3jks8pclq0x25";
+    };
+
+    preBuild = "export GOPATH=$GOPATH:$NIX_BUILD_TOP/go/src/${goPackagePath}/Godeps/_workspace";
+    buildInputs = [ pkgs.gmp ];
+
+    meta = with stdenv.lib; {
+      description = "Official golang implementation of the Ethereum protocol";
+      license = licenses.lgpl3;
+      homepage = http://ethereum.github.io/go-ethereum;
+      maintainers = with maintainers; [ offline ];
+    };
+  };
+
   go-flags = buildFromGitHub {
     rev    = "1b89bf73cd2c3a911d7b2a279ab085c4a18cf539";
     owner  = "jessevdk";
