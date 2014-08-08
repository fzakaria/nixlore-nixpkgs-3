From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] also recursively patch "self"
Date: Fri, 08 Aug 2014 03:26:07 +0000
Message-ID: <3491.patch.eb8615ae644b@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/eb8615ae644b1c6eb5566ad362aca69da00aa6aa
X-GitHub-Login: pikajude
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
