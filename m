From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldns: multiple outputs
Date: Tue, 15 Nov 2016 13:21:10 +0000
Message-ID: <20430.patch.12951219c61d@nixpkgs.nixlore.dev>
In-Reply-To: <20430@nixpkgs.nixlore.dev>
References: <20430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20430/commits/12951219c61d4070a786366ca5aa3f601b4aae64
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ldns/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/ldns/default.nix b/pkgs/development/libraries/ldns/default.nix
index c279d698e129..883625e551a7 100644
--- a/pkgs/development/libraries/ldns/default.nix
+++ b/pkgs/development/libraries/ldns/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "1kf8pkwhcssvgzhh6ha1pjjiziwvwmfaali7kaafh6118mcy124b";
   };
 
+  outputs = [ "out" "dev" ];
+
   patches = [ ./perl-5.22-compat.patch ];
 
   postPatch = ''
@@ -19,6 +21,10 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-ssl=${openssl.dev}" "--with-drill" ];
 
+  postInstall = ''
+    moveToOutput "bin/ldns-config" "$dev"
+  '';
+
   meta = with stdenv.lib; {
     description = "Library with the aim of simplifying DNS programming in C";
     license = licenses.bsd3;
