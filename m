From: "fuwa" <echowss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altcoins.aeon: 0.12.0.0 -> 0.12.6.0
Date: Mon, 19 Nov 2018 02:39:07 +0000
Message-ID: <50663.patch.92cf923206b0@nixpkgs.nixlore.dev>
In-Reply-To: <50663@nixpkgs.nixlore.dev>
References: <50663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50663/commits/92cf923206b077f799ddc2788906c607f5b840f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/aeon/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/altcoins/aeon/default.nix b/pkgs/applications/altcoins/aeon/default.nix
index 0489c8b649f5..4bff3aa23296 100644
--- a/pkgs/applications/altcoins/aeon/default.nix
+++ b/pkgs/applications/altcoins/aeon/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchFromGitHub, cmake, pkgconfig, git, doxygen, graphviz
 , boost, miniupnpc, openssl, unbound, cppzmq
-, zeromq, pcsclite, readline
+, zeromq, pcsclite, readline, libsodium
 }:
 
 let
-  version = "0.12.0.0";
+  version = "0.12.6.0";
 in
 stdenv.mkDerivation {
   name = "aeon-${version}";
@@ -12,16 +12,16 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "aeonix";
     repo = "aeon";
-    rev = "v${version}";
+    rev = "v${version}-aeon";
     fetchSubmodules = true;
-    sha256 = "1schzlscslhqq7zcd68b1smqlaf7k789x1rwpplm7qi5iz9a8cfr";
+    sha256 = "19r1snqwixccl27jwv6i0s86qck036pdlhyhl891bbiyvi55h14n";
   };
 
   nativeBuildInputs = [ cmake pkgconfig git doxygen graphviz ];
 
   buildInputs = [
     boost miniupnpc openssl unbound
-    cppzmq zeromq pcsclite readline
+    cppzmq zeromq pcsclite readline libsodium
   ];
 
   cmakeFlags = [
