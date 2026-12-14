From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.time-machine: fix build on exotic platforms
Date: Mon, 14 Dec 2026 18:50:27 +0000
Message-ID: <602426.patch.6f276f76b168@nixpkgs.nixlore.dev>
In-Reply-To: <602426@nixpkgs.nixlore.dev>
References: <602426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602426/commits/6f276f76b16842f28992954e2d3e4789800349eb
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/time-machine/default.nix           | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index 9e9ab369187e..c72df7a5d311 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -24,17 +24,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-J7SWJzjmpmiAw3S5xykI0MBFw4ysgPjKgTBexfMshXk=";
   };
 
-  # Only use -mno-omit-leaf-frame-pointer where supported
-  # https://github.com/adamchainz/time-machine/pull/692
-  # FIXME: remove in next update
-  patches = lib.optionals (!stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.isAarch64) [
-    (fetchpatch2 {
-      url = "https://github.com/adamchainz/time-machine/commit/42b65d0bc3c08fc4647ecf3375b6119a2be56b34.patch?full_index=1";
-      excludes = [ "docs/changelog.rst" ];
-      hash = "sha256-dlmOk7zwHF7/SVawmrwXHc7+BEqBrk37uT7GcZwVz+E=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [ python-dateutil ];
