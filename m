From: "John Ericson" <jericson@galois.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] In `lib/trivial/makeExtensible*` allow extenders to refer to refixer function
Date: Mon, 05 Dec 2016 17:04:58 +0000
Message-ID: <20927.patch.f4a3beff1588@nixpkgs.nixlore.dev>
In-Reply-To: <20927@nixpkgs.nixlore.dev>
References: <20927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20927/commits/f4a3beff1588c4ab69a91149c6b71db2cc9391cf
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As [reported][1] by @FRidh, `pkgs.overridePackages` no longer works because
that function is added to the attribute set *after* fixing. Precisely, that
means the `include pkgs` in `allpackages.nix` doesn't pick it up with the
rest of the final fixed package set.

This changes changes `makeExtensibleWithCustomName`, and by extension plain
`makeExtensible` so that the refixer function is added as a final extension
before fixing.

[1]: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-264695646
---
 lib/trivial.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 7860b9499390..8dc3e1f10dde 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -74,9 +74,9 @@ rec {
   # Same as `makeExtensible` but the name of the extending attribute is
   # customized.
   makeExtensibleWithCustomName = extenderName: rattrs:
-    fix' rattrs // {
+    fix' (extends (_: _: {
       ${extenderName} = f: makeExtensibleWithCustomName extenderName (extends f rattrs);
-   };
+    }) rattrs);
 
   # Flip the order of the arguments of a binary function.
   flip = f: a: b: f b a;
