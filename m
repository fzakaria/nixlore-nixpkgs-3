From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] cc-wrapper: GNAT wrapper stop caring about `-m32`
Date: Thu, 14 Sep 2017 20:59:23 +0000
Message-ID: <29396.patch.45d4b27d025e@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396/commits/45d4b27d025ec71adc1218bcb2c02e50bcc08492
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It need not concern itself with 32-bit dynamic linking; ld-wrapper handles that now.
---
 pkgs/build-support/cc-wrapper/gnat-wrapper.sh | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
index 7a0eb28be636..0ac8f313ea18 100644
--- a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
@@ -36,10 +36,6 @@ for i in "$@"; do
         dontLink=1
     elif [ "${i:0:1}" != - ]; then
         nonFlagArgs=1
-    elif [ "$i" = -m32 ]; then
-        if [ -e @out@/nix-support/dynamic-linker-m32 ]; then
-            NIX_@infixSalt@_LDFLAGS+=" -dynamic-linker $(< @out@/nix-support/dynamic-linker-m32)"
-        fi
     fi
 done
 
