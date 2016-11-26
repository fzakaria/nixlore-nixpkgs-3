From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nodejs: building and paxmarking mksnapshot in preBuild
Date: Sat, 26 Nov 2016 09:39:29 +0000
Message-ID: <20727.patch.d16daf8321c7@nixpkgs.nixlore.dev>
In-Reply-To: <20727@nixpkgs.nixlore.dev>
References: <20727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20727/commits/d16daf8321c7670aa05163eb4de6c27abfa9a91c
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index b71f39ca420f..0e564e7d249e 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -45,9 +45,12 @@ in
 
     patches = optionals stdenv.isDarwin [ ./no-xcode.patch ];
 
-    preBuild = optionalString stdenv.isDarwin ''
+preBuild = optionalString stdenv.isDarwin ''
       sed -i -e "s|tr1/type_traits|type_traits|g" \
       -e "s|std::tr1|std|" src/util.h
+    '' + ''
+      make -j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES} -C $out mksnapshot
+      paxmark m $out/bin/mksnapshot
     '';
 
     prePatch = ''
