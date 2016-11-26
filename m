From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update nodejs.nix
Date: Sat, 26 Nov 2016 09:39:31 +0000
Message-ID: <20727.patch.e42b8a7a2444@nixpkgs.nixlore.dev>
In-Reply-To: <20727@nixpkgs.nixlore.dev>
References: <20727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20727/commits/e42b8a7a2444f68a0dfa0c2a633185f5baf85b27
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 70fad250cb47..92955a8402f0 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -49,7 +49,7 @@ in
       sed -i -e "s|tr1/type_traits|type_traits|g" \
       -e "s|std::tr1|std|" src/util.h
     '' + ''
-      make -j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES} -C $out mksnapshot
+      make -j${nix.buildCores} -l${nix.buildCores} -C $out mksnapshot
       paxmark m $out/bin/mksnapshot
     '';
 
