From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/release: Fallback if .videos doesn't exist
Date: Mon, 28 May 2018 07:07:42 +0000
Message-ID: <41165.patch.eed7269439f8@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165/commits/eed7269439f8c3c78ced4f2ea4dc434bc799d2c9
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some tests such as runInMachine, there is neither a .videos
attribute nor does it actually need to record videos.

However, right now it still does record videos so we need to fix that
soon.

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index df1b5bfd6664..ce585819e896 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -23,7 +23,7 @@ let
       inherit system;
       pkgs = import ./.. { inherit system; };
       callTest = config: {
-        ${system} = hydraJob config.test.videos;
+        ${system} = hydraJob (config.test.videos or config.test);
       };
     } // {
       # for typechecking of the scripts and evaluation of
