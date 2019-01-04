From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Fri, 04 Jan 2019 08:26:31 +0000
Message-ID: <53390.patch.18a64efbd08d@nixpkgs.nixlore.dev>
In-Reply-To: <53390@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390/commits/18a64efbd08dd4b30e8cfa136164ba0fccb44616
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: andrew-d <andrew@du.nham.ca>
---
 pkgs/development/go-modules/generic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 56ccbc6f1697..eb45f446dc9d 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -166,7 +166,7 @@ let
       if [ -z "$enableParallelBuilding" ]; then
           export NIX_BUILD_CORES=1
       fi
-      for pkg in getGoDirs ""; do
+      for pkg in $(getGoDirs ""); do
         buildGoDir install "$pkg"
       done
     '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
@@ -188,7 +188,7 @@ let
     checkPhase = args.checkPhase or ''
       runHook preCheck
 
-      for pkg in getGoDirs test; do
+      for pkg in $(getGoDirs test); do
         buildGoDir test "$pkg"
       done
 
