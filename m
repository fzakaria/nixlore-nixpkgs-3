From: "Guilherme Silva" <guilhermehas@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding --local-interfaces flag in Agda build
Date: Wed, 22 Apr 2020 15:36:29 +0000
Message-ID: <85784.patch.916f8dc63e2b@nixpkgs.nixlore.dev>
In-Reply-To: <85784@nixpkgs.nixlore.dev>
References: <85784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85784/commits/916f8dc63e2b95771bc8599522d23fbc97d7ac64
X-GitHub-Login: guilhermehas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag is to return the last behavior to generates agdai files inside the directory of the libraries.
This is necessary because nix store is write protected and these files are necessary to run the library without needing to copy it to a different directory.
---
 pkgs/build-support/agda/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index 0d054eaa5469..4064d83f9a81 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -49,11 +49,11 @@ let
                   ++ [ "." ];
     buildFlags = stdenv.lib.concatMap (x: ["-i" x]) self.includeDirs;
 
-    agdaWithArgs = "${Agda}/bin/agda ${toString self.buildFlags}";
+    agdaWithArgs = "${Agda}/bin/agda  ${toString self.buildFlags}";
 
     buildPhase = ''
       runHook preBuild
-      ${self.agdaWithArgs} ${self.everythingFile}
+      ${self.agdaWithArgs} --local-interfaces ${self.everythingFile}
       runHook postBuild
     '';
 
