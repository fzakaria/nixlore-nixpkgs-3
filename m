From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] typo
Date: Sat, 26 Nov 2016 09:39:30 +0000
Message-ID: <20727.patch.ce4cb3b0801b@nixpkgs.nixlore.dev>
In-Reply-To: <20727@nixpkgs.nixlore.dev>
References: <20727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20727/commits/ce4cb3b0801bfb2f72173232fc3f72a72ba3c30f
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 0e564e7d249e..70fad250cb47 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -45,7 +45,7 @@ in
 
     patches = optionals stdenv.isDarwin [ ./no-xcode.patch ];
 
-preBuild = optionalString stdenv.isDarwin ''
+    preBuild = optionalString stdenv.isDarwin ''
       sed -i -e "s|tr1/type_traits|type_traits|g" \
       -e "s|std::tr1|std|" src/util.h
     '' + ''
