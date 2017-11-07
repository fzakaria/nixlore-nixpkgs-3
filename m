From: =?utf-8?q?Christian_Kj=C3=A6r?= <ckl@codetalk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: specify CXXFLAGS for macOS
Date: Tue, 07 Nov 2017 05:58:18 +0000
Message-ID: <31348.patch.233a0b3f3679@nixpkgs.nixlore.dev>
In-Reply-To: <31348@nixpkgs.nixlore.dev>
References: <31348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31348/commits/233a0b3f36790e1219938a539b769f9bce42b770
X-GitHub-Login: Tehnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #31059
---
 pkgs/development/interpreters/php/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index c967ed2b8623..b28d5acf9786 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -20,10 +20,12 @@ let
 
       enableParallelBuilding = true;
 
-  nativeBuildInputs = [ pkgconfig ];
+      nativeBuildInputs = [ pkgconfig ];
       buildInputs = [ flex bison ]
         ++ lib.optional stdenv.isLinux systemd;
 
+      CXXFLAGS = lib.optional stdenv.cc.isClang "-std=c++11";
+
       flags = {
 
         # much left to do here...
