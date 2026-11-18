From: "Jason Bowman" <jason@json64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.types: compare elemTypeFunctorWith parameters before elemType
Date: Wed, 18 Nov 2026 01:40:41 +0000
Message-ID: <589721.patch.ff1e00bbf350@nixpkgs.nixlore.dev>
In-Reply-To: <589721@nixpkgs.nixlore.dev>
References: <589721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589721/commits/ff1e00bbf350be9dd1e322dbf0b26f54fb514c34
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An elemType merge that throws no longer hides a mismatch in the other parameters.

Assisted-by: Claude Code (claude-opus-5-6)
---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index fc2a652f6a5a..2ac38108b612 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -112,7 +112,7 @@ let
           merged = a.elemType.typeMerge b.elemType.functor;
         in
         # This helper cannot merge parameters other than elemType, so it requires them to be equal.
-        if merged == null || removeAttrs a [ "elemType" ] != removeAttrs b [ "elemType" ] then
+        if removeAttrs a [ "elemType" ] != removeAttrs b [ "elemType" ] || merged == null then
           null
         else
           a // { elemType = merged; };
