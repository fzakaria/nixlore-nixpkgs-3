From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zap: 2.4.3 -> 2.5.0
Date: Mon, 27 Jun 2016 09:35:40 +0000
Message-ID: <16548.patch.1fbdc4f83824@nixpkgs.nixlore.dev>
In-Reply-To: <16548@nixpkgs.nixlore.dev>
References: <16548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16548/commits/1fbdc4f838245e034354bee4b0b1c738ca545fe2
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zap/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 896f260f2e9d..c35aa37d24ef 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "zap-${version}";
-  version = "2.4.3";
+  version = "2.5.0";
   src = fetchFromGitHub {
     owner = "zaproxy";
     repo = "zaproxy";
     rev ="${version}";
-    sha256 = "1np9jxy09j8wzqcxw3c71x9hwrrbkjlz7qw903kv43wr74mv2snd";
+    sha256 = "12bd0f2zrs7cvcyy2xj31m3szxrr2ifdjyd24z047qm465z3hj33";
   };
 
   buildInputs = [ jdk ant ];
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p "$out/share"
-    tar xvf  "ZAP_${version}_Linux.tar.gz" -C "$out/share/"
+    tar xvf  "ZAP_Dev Build_Linux.tar.gz" -C "$out/share/"
     mkdir -p "$out/bin"
     echo "#!/bin/sh" > "$out/bin/zap"
-    echo \"$out/share/ZAP_${version}/zap.sh\" >> "$out/bin/zap"
+    echo \"$out/share/ZAP_Dev\ Build/zap.sh\" >> "$out/bin/zap"
     chmod +x "$out/bin/zap"
   '';
 
