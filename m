From: "Nahum Shalman" <nshalman@uber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonnet: ship new jsonnetfmt binary
Date: Wed, 03 Jul 2019 13:46:26 +0000
Message-ID: <64249.patch.d507fba9d31a@nixpkgs.nixlore.dev>
In-Reply-To: <64249@nixpkgs.nixlore.dev>
References: <64249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64249/commits/d507fba9d31a55fb7c525220f37840b3fe6780fd
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jsonnet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/jsonnet/default.nix b/pkgs/development/compilers/jsonnet/default.nix
index d0e689b67605..7bbad0e12016 100644
--- a/pkgs/development/compilers/jsonnet/default.nix
+++ b/pkgs/development/compilers/jsonnet/default.nix
@@ -15,12 +15,14 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "jsonnet"
+    "jsonnetfmt"
     "libjsonnet.so"
   ];
 
   installPhase = ''
     mkdir -p $out/bin $out/lib $out/include
     cp jsonnet $out/bin/
+    cp jsonnetfmt $out/bin/
     cp libjsonnet*.so $out/lib/
     cp -a include/*.h $out/include/
   '';
