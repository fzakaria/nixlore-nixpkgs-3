From: "Daniel Fullmer" <daniel.fullmer@yale.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerotierone: hardcoded path fix
Date: Sun, 28 Feb 2016 03:21:09 +0000
Message-ID: <13530.patch.110dfca98896@nixpkgs.nixlore.dev>
In-Reply-To: <13530@nixpkgs.nixlore.dev>
References: <13530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13530/commits/110dfca98896cda1599eb873aef623c7bd9c92de
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New code in zerotier broke the previous substitution where we refer to
the correct path for "ip".
---
 pkgs/tools/networking/zerotierone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index e2ba2102d76b..9f5f777a239b 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
       substituteInPlace ./make-linux.mk \
           --replace 'CXX=$(shell which clang++ g++ c++ 2>/dev/null | head -n 1)' "CC=${gcc}/bin/g++";
       substituteInPlace ./osdep/LinuxEthernetTap.cpp \
-          --replace '/sbin/ip' "${iproute}/bin/ip"
+          --replace 'execlp("ip",' 'execlp("${iproute}/bin/ip",'
   '';
 
   buildInputs = [ openssl lzo zlib gcc iproute ];
