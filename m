From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_36: 2.36.0 -> 2.36.1
Date: Mon, 14 Dec 2026 19:04:06 +0000
Message-ID: <602430.patch.44574189a08c@nixpkgs.nixlore.dev>
In-Reply-To: <602430@nixpkgs.nixlore.dev>
References: <602430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602430/commits/44574189a08c7956a9525235af2828a3f41cd63f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the release notes in https://hydra.nixos.org/build/357405014/download/4/manual/release-notes/rl-2.36.html.

(cherry picked from commit 34c6d967fda0c2bfb316e4a830d89aa5cf058410)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index e9c8b93f1107..0dcf9440b83a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -207,14 +207,14 @@ lib.makeExtensible (
 
       nixComponents_2_36 =
         (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.36.0";
+          version = "2.36.1";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_2_36";
           src = removeFunctionalTests commonDisabledTests (fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
             tag = version;
-            hash = "sha256-dAZ9r19Uly7v21BFV4oZvHo3cLCXIRlkDCzVhQJ+M+A=";
+            hash = "sha256-CjvipPJ0aDtROtG9A9M/hKnP13+ZJCgei31KsIwUMN4=";
           });
         }).appendPatches
           [ ];
