From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Recode: Build on OS X
Date: Fri, 16 May 2014 21:40:19 +0000
Message-ID: <2671.patch.d04c84d0ac45@nixpkgs.nixlore.dev>
In-Reply-To: <2671@nixpkgs.nixlore.dev>
References: <2671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2671/commits/d04c84d0ac45d98c081487d8eb6a493b89a0f26d
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/recode/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/text/recode/default.nix b/pkgs/tools/text/recode/default.nix
index 8a15d0b9b561..21b35682e4e8 100644
--- a/pkgs/tools/text/recode/default.nix
+++ b/pkgs/tools/text/recode/default.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation rec {
     substituteInPlace src/Makefile.am --replace "ansi2knr" ""
 
     autoreconf -fi
+  ''
+  + stdenv.lib.optionalString stdenv.isDarwin ''
+    export LDFLAGS=-lintl
   '';
 
   #doCheck = true; # doesn't work yet
