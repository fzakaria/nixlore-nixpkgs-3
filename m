From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qrencode: fix tests
Date: Tue, 01 Jan 2019 16:20:19 +0000
Message-ID: <53149.patch.317249e5aec3@nixpkgs.nixlore.dev>
In-Reply-To: <53149@nixpkgs.nixlore.dev>
References: <53149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53149/commits/317249e5aec33c4995ee53ee11513ddd571e3b53
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qrencode/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/qrencode/default.nix b/pkgs/development/libraries/qrencode/default.nix
index 7e6b20599aff..1cbdf1ffdf8a 100644
--- a/pkgs/development/libraries/qrencode/default.nix
+++ b/pkgs/development/libraries/qrencode/default.nix
@@ -14,8 +14,22 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ SDL2 libpng ];
 
+  configureFlags = [
+    "--with-tests"
+  ];
+
   doCheck = true;
 
+  checkPhase = ''
+    runHook preCheck
+
+    pushd tests
+    ./test_basic.sh
+    popd
+
+    runHook postCheck
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://fukuchi.org/works/qrencode/;
     description = "C library for encoding data in a QR Code symbol";
