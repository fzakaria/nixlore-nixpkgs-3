From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/62] libbass: evaluation nitpicks
Date: Tue, 29 Aug 2017 15:12:49 +0000
Message-ID: <28690.patch.15bac19cd218@nixpkgs.nixlore.dev>
In-Reply-To: <28690@nixpkgs.nixlore.dev>
References: <28690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28690/commits/15bac19cd2189815d718f62efbd83e466766ebef
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- specify meta.platforms to avoid trying to evaluate when it shouldn't
- use `throw` instead of `abort`, as that's the convention for similar cases
---
 pkgs/development/libraries/audio/libbass/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index dedfa5ceb352..4c2918c922da 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -42,7 +42,7 @@ let
     installPhase =
       let so =
             if bass.so ? ${stdenv.system} then bass.so.${stdenv.system}
-            else abort "${name} not packaged for ${stdenv.system} (yet).";
+            else throw "${name} not packaged for ${stdenv.system} (yet).";
       in ''
         mkdir -p $out/{lib,include}
         install -m644 -t $out/lib/ ${so}
@@ -53,6 +53,7 @@ let
       description = "Shareware audio library";
       homepage = https://www.un4seen.com/;
       license = licenses.unfreeRedistributable;
+      platforms = builtins.attrNames bass.so;
     };
   };
 
