From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Messed up `or` operator precedence
Date: Tue, 20 Mar 2018 02:28:16 +0000
Message-ID: <37399.patch.ec2aff0be670@nixpkgs.nixlore.dev>
In-Reply-To: <37399@nixpkgs.nixlore.dev>
References: <37399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37399/commits/ec2aff0be670646bd5dbb3da7ae6f59afd36e215
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Github broke oddly on my previous PR, so I tested and merged by hand.
Otherwise ofborg would have caught this.
---
 pkgs/top-level/release-lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index b410348d1e89..623c9d9cb000 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -122,7 +122,7 @@ rec {
     let res = builtins.tryEval (
       if isDerivation value then
         value.meta.hydraPlatforms
-          or supportedMatches (value.meta.platforms or [ "x86_64-linux" ])
+          or (supportedMatches (value.meta.platforms or [ "x86_64-linux" ]))
       else if value.recurseForDerivations or false || value.recurseForRelease or false then
         packagePlatforms value
       else
