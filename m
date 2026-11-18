From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.types: clarify elemTypeFunctorWith parameter comment
Date: Wed, 18 Nov 2026 01:40:40 +0000
Message-ID: <589721.patch.2b98628a9f55@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/2b98628a9f550340cf9418f40871b3324133fbc1
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118014040.twaTECFYDOtUiXGj5I3mv_idv5FTwRhtuSHbPobiKCA@z>

The helper has no way to merge parameters other than elemType, so it requires them to be equal; the old wording implied they are inherently unmergeable.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 49ed51937d93..fc2a652f6a5a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -111,7 +111,7 @@ let
         let
           merged = a.elemType.typeMerge b.elemType.functor;
         in
-        # Parameters other than elemType have no merge operation, so they must agree.
+        # This helper cannot merge parameters other than elemType, so it requires them to be equal.
         if merged == null || removeAttrs a [ "elemType" ] != removeAttrs b [ "elemType" ] then
           null
         else
