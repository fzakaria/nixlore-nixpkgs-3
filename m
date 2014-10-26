From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/71] also recursively patch "self"
Date: Sun, 26 Oct 2014 20:11:09 +0000
Message-ID: <4677.patch.efa528a415a2@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/efa528a415a268fee90e1d1fae285f302b952f90
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index f9ebab243f0b..6350ae5e6db4 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -120,6 +120,9 @@ self = rec {
     sha256 = "19hhlq5cp0cgm9b8daxjn8rkk8fq7bxxv1gd43l2hk0qgy7kx4z7";
   };
 };
-  boringPatches = callPackage ./patches.nix { inherit ruby; gems = self; };
+  # TODO: refactor mutual recursion here
+  # it looks a lot like the importGems function above, but it's too late at night
+  # to write a more generic version
+  boringPatches = callPackage ./patches.nix { inherit ruby; gems = patchedSelf; };
   patchedSelf = patchGemsWith self boringPatches;
 in patchedSelf
