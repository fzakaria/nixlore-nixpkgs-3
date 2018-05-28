From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/release: Switch tests to use encoded videos
Date: Mon, 28 May 2018 07:07:40 +0000
Message-ID: <41165.patch.b9de47d88a0d@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165/commits/b9de47d88a0d5797f5bff36bd06fafd2cef7790a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mainly for Hydra so that the videos show up in the build
products. Encoding this to WebM takes a while especially for long test
runs, but it also helps debugging tests without the need to manually run
the encoding process on the actual output path of the test runner's
videos.

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index abaa7ef9a711..df1b5bfd6664 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -23,7 +23,7 @@ let
       inherit system;
       pkgs = import ./.. { inherit system; };
       callTest = config: {
-        ${system} = hydraJob config.test;
+        ${system} = hydraJob config.test.videos;
       };
     } // {
       # for typechecking of the scripts and evaluation of
