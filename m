From: "Nick Novitski" <nick@expo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ngrok-2: 2.2.8 -> 2.3.18
Date: Fri, 15 Mar 2019 21:10:35 +0000
Message-ID: <57722.patch.5412ad95f06b@nixpkgs.nixlore.dev>
In-Reply-To: <57722@nixpkgs.nixlore.dev>
References: <57722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57722/commits/5412ad95f06ba798e5830dc8fddd36fbb50bb7e2
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ngrok-2/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/ngrok-2/default.nix b/pkgs/tools/networking/ngrok-2/default.nix
index 12ccfac55fa8..500ea3d70470 100644
--- a/pkgs/tools/networking/ngrok-2/default.nix
+++ b/pkgs/tools/networking/ngrok-2/default.nix
@@ -4,17 +4,17 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "ngrok-${version}";
-  version = "2.2.8";
+  version = "2.3.18";
 
   src = if stdenv.isLinux && stdenv.isi686 then fetchurl {
-    url = "https://bin.equinox.io/a/bAxP1reZDmJ/ngrok-${version}-linux-386.tar.gz";
-    sha256 = "0s5ymlaxrvm13q3mlvfirh74sx60qh56c5sgdma2r7q5qlsq41xg";
+    url = "https://bin.equinox.io/a/dxXUN9EdeBT/ngrok-${version}-linux-386.tar.gz";
+    sha256 = "108x3qchcklbkn7n3af0zxwpwmfp7wddblsn62ycnn9krcxhrn6f";
   } else if stdenv.isLinux && stdenv.isx86_64 then fetchurl {
-    url = "https://bin.equinox.io/a/iVLSfdAz1X4/ngrok-${version}-linux-amd64.tar.gz";
-    sha256 = "1mn9iwgy6xzrjihikwc2k2j59igqmph0cwx17qp0ziap9lp5xxad";
+    url = "https://bin.equinox.io/a/hUH1g1ZF2Gp/ngrok-${version}-linux-amd64.tar.gz";
+    sha256 = "04zg6m8kv77wrh4bm5gpkzh1h348dlml04m786yb44x07klkc4lc";
   } else if stdenv.isDarwin then fetchurl {
-    url = "https://bin.equinox.io/a/n1hZCd9dMfL/ngrok-${version}-darwin-386.tar.gz";
-    sha256 = "0rzy3m1zdnlm1mvz2q5lw359llspva7lr4fbzjwhxwznnszqpmh1";
+    url = "https://bin.equinox.io/a/dGemqkBEuXf/ngrok-${version}-darwin-386.tar.gz";
+    sha256 = "0zgfr0wmk7alz3qlal6x2knmxcp31gkljlhqgidi4d6wvv4c17zq";
   } else throw "platform ${stdenv.hostPlatform.system} not supported!";
 
   sourceRoot = ".";
