From: "Ruslan Babayev" <ruslan@babayev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchbower: add git to build inputs
Date: Tue, 13 Sep 2016 21:41:58 +0000
Message-ID: <18569.patch.c8c54813f246@nixpkgs.nixlore.dev>
In-Reply-To: <18569@nixpkgs.nixlore.dev>
References: <18569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18569/commits/c8c54813f2462432bffa723bbfa425ea9cb5841a
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchbower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchbower/default.nix b/pkgs/build-support/fetchbower/default.nix
index 11d88ae10e9f..c7db023ccfae 100644
--- a/pkgs/build-support/fetchbower/default.nix
+++ b/pkgs/build-support/fetchbower/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, bower2nix }:
+{ stdenv, lib, bower2nix, git }:
 let
   bowerVersion = version:
     let
@@ -20,7 +20,7 @@ let
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
     inherit outputHash;
-    buildInputs = [ bower2nix ];
+    buildInputs = [ bower2nix git ];
   };
 
 in fetchbower
