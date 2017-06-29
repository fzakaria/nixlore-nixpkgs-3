From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum-ltc: 2.6.4.2 -> 2.8.3.5
Date: Thu, 29 Jun 2017 08:57:06 +0000
Message-ID: <26960.patch.f0a09983b22d@nixpkgs.nixlore.dev>
In-Reply-To: <26960@nixpkgs.nixlore.dev>
References: <26960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26960/commits/f0a09983b22d9f19e639b14cda70985ff6d8581a
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum-ltc/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/electrum-ltc/default.nix b/pkgs/applications/misc/electrum-ltc/default.nix
index 50cc434f6319..89e312200f25 100644
--- a/pkgs/applications/misc/electrum-ltc/default.nix
+++ b/pkgs/applications/misc/electrum-ltc/default.nix
@@ -5,24 +5,29 @@
 
 python2Packages.buildPythonApplication rec {
   name = "electrum-ltc-${version}";
-  version = "2.6.4.2";
+  version = "2.8.3.5";
 
   src = fetchurl {
     url = "https://electrum-ltc.org/download/Electrum-LTC-${version}.tar.gz";
-    sha256 = "0sqcyk6n6kgaiinnwh6mzbbn4whk3ga59r5bw5rqmnnfqk1xdnb4";
+    sha256 = "1g412p4mqicl27axcalsj7z4xx595cq0gifn6p66mr9pd7wafg5l";
   };
 
   propagatedBuildInputs = with python2Packages; [
     pyqt4
-    slowaes
+    pysocks
     ecdsa
     pbkdf2
     requests
     qrcode
     ltc_scrypt
-    protobuf3_0
+    protobuf3_2
+    pyaes
     dns
     jsonrpclib
+
+    # plugins
+    keepkey
+    trezor
   ];
 
   preBuild = ''
@@ -48,7 +53,7 @@ python2Packages.buildPythonApplication rec {
     homepage = https://electrum-ltc.org/;
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ asymmetric ];
+    maintainers = with maintainers; [ asymmetric np ];
   };
 }
 
