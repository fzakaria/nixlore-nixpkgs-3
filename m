From: "Anton Fedotov" <fedotovad@ecotelecom.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: create symlinks to gcc lib & include in ccache-links directory
Date: Wed, 09 Dec 2015 06:03:47 +0000
Message-ID: <11566.patch.cbe786a53062@nixpkgs.nixlore.dev>
In-Reply-To: <11566@nixpkgs.nixlore.dev>
References: <11566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11566/commits/cbe786a53062cd6f0f9f5ebe4cc607d7a44fe3ca
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes compilation errors when using ccache wrapper:
```
cc1: error: /nix/store/19vvbsjs6l6j0r22albzhysxfvr94imf-ccache-links/lib/gcc/*/*/include-fixed: No such file or directory
```
---
 pkgs/development/tools/misc/ccache/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index fb6d03c6e85a..ed87428f98df 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation {
             ln -s ${gcc.cc}/bin/$executable $out/bin/$executable
           fi
         done
+        for file in $(ls ${gcc.cc} | grep -vw bin); do
+          ln -s ${gcc.cc}/$file $out/$file
+        done
       '');
   };
 
