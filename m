From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jzmq: fix missing shasum in fetchgit src
Date: Thu, 24 Dec 2015 05:49:13 +0000
Message-ID: <11921.patch.f7abd50145d6@nixpkgs.nixlore.dev>
In-Reply-To: <11921@nixpkgs.nixlore.dev>
References: <11921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11921/commits/f7abd50145d6df33a7370fbe02d8bd3673e6f425
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/jzmq/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/java/jzmq/default.nix b/pkgs/development/libraries/java/jzmq/default.nix
index 508b188aef72..4576c1a1c72b 100644
--- a/pkgs/development/libraries/java/jzmq/default.nix
+++ b/pkgs/development/libraries/java/jzmq/default.nix
@@ -6,6 +6,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     url = git://github.com/zeromq/jzmq.git;
     rev = "946fd39780423b2df6e5efd9fa2cd863fd79c9db";
+    sha256 = "0j6kfmngqw2gpyxc1ak67d65l208vrb0h8bm8svclia8b339m37a";
   };
 
   buildInputs = [ automake autoconf libtool pkgconfig zeromq2 jdk ];
