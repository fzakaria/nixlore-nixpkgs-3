From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ccache: remove assertion that allows building only on Linux
Date: Tue, 06 Jan 2015 14:47:18 +0000
Message-ID: <5605.patch.19956bd32831@nixpkgs.nixlore.dev>
In-Reply-To: <5605@nixpkgs.nixlore.dev>
References: <5605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5605/commits/19956bd32831452ed57016af32d3baec1ee6a270
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ccache/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index cb3c78c28b49..4bccbaff3145 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -1,7 +1,5 @@
 {stdenv, fetchurl, runCommand, gcc, zlib}:
 
-assert stdenv.isLinux;
-
 let
   ccache =
 stdenv.mkDerivation {
