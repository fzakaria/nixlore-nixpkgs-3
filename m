From: "evujumenuk" <evujumenuk@mailinator.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trivial-builders: use shellcheck instead of 'sh -n'
Date: Mon, 07 Aug 2017 01:34:16 +0000
Message-ID: <28001.patch.aae5cbd1bd72@nixpkgs.nixlore.dev>
In-Reply-To: <28001@nixpkgs.nixlore.dev>
References: <28001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28001/commits/aae5cbd1bd724265570068fe8a2cea2563f5b0bc
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 14553c33e039..f7d579a05e7d 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, stdenvNoCC, lndir }:
+{ lib, stdenv, stdenvNoCC, lndir, shellcheck }:
 
 let
 
@@ -68,7 +68,7 @@ rec {
         ${text}
         '';
       checkPhase = ''
-        ${stdenv.shell} -n $out
+        ${shellcheck}/bin/shellcheck $out
       '';
     };
 
