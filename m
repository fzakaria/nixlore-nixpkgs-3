From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bundlerEnv: always include default gems
Date: Tue, 11 Dec 2018 21:35:23 +0000
Message-ID: <51884.patch.26053cae7424@nixpkgs.nixlore.dev>
In-Reply-To: <51884@nixpkgs.nixlore.dev>
References: <51884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51884/commits/26053cae74248f77bf34fb2a3f0efa0ec2af822f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"default" isn't really a group, it's more the absence of one. With
Bundler, this means that a gem should be installed unconditionally,
regardless of which groups are specified. It doesn't really make sense
to allow these gems to be omitted from a bundlerEnv.
---
 pkgs/development/ruby-modules/bundled-common/functions.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/bundled-common/functions.nix b/pkgs/development/ruby-modules/bundled-common/functions.nix
index f477b2bee7cb..6324f27e9faf 100644
--- a/pkgs/development/ruby-modules/bundled-common/functions.nix
+++ b/pkgs/development/ruby-modules/bundled-common/functions.nix
@@ -52,7 +52,7 @@ in rec {
 
   groupMatches = groups: attrs:
     groups == null || !(attrs ? "groups") ||
-      (intersectLists groups attrs.groups) != [];
+      (intersectLists (groups ++ [ "default" ]) attrs.groups) != [];
 
   applyGemConfigs = attrs:
     (if gemConfig ? "${attrs.gemName}"
