From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-code: 1.100 -> 1.101
Date: Wed, 23 Dec 2015 01:24:08 +0000
Message-ID: <11892.patch.78cdadf2a235@nixpkgs.nixlore.dev>
In-Reply-To: <11892@nixpkgs.nixlore.dev>
References: <11892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11892/commits/78cdadf2a2356d9cc7970cd9fa51ddbd9a323367
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/fira-code/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
index 625794d9d3b7..92caf866eec3 100644
--- a/pkgs/data/fonts/fira-code/default.nix
+++ b/pkgs/data/fonts/fira-code/default.nix
@@ -2,16 +2,15 @@
 
 stdenv.mkDerivation rec {
   name = "fira-code-${version}";
-  version = "1.100";
+  version = "1.101";
 
   src = fetchurl {
     url = "https://github.com/tonsky/FiraCode/releases/download/${version}/FiraCode_${version}.zip";
-    sha256 = "1fprryfy8b79ncya1jzbzbxs75kvr1zwinflr8sl3d2m1r5kl03x";
+    sha256 = "0wbjk4cyibyjp7kjvwnm7as1ch312zwjbi469v26sl41svf53s5v";
   };
 
   buildInputs = [ unzip ];
   phases = [ "unpackPhase" "installPhase" ];
-  sourceRoot = ".";
 
   installPhase = ''
     mkdir -p $out/share/fonts/opentype
