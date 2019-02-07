From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ninja: Add comment explaining the consistent ID patch
Date: Thu, 07 Feb 2019 22:41:27 +0000
Message-ID: <55421.patch.3abe3449871e@nixpkgs.nixlore.dev>
In-Reply-To: <55421@nixpkgs.nixlore.dev>
References: <55421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55421/commits/3abe3449871e689aece092bb579a8267619660a5
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: grahamc <graham@grahamc.com>
---
 pkgs/development/tools/build-managers/ninja/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
index b03a553f130a..8cce2b88317d 100644
--- a/pkgs/development/tools/build-managers/ninja/default.nix
+++ b/pkgs/development/tools/build-managers/ninja/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # Make builds reproducible by generating the same IDs from the same inputs.
     (fetchpatch {
       name = "consistent-doc-ids";
       url = "https://github.com/ninja-build/ninja/commit/9aa947471fcfc607bec6d92a1a6eed5c692edbaf.patch";
