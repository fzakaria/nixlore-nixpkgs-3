From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv.mkDerivation: inherit `src.meta`
Date: Sat, 17 Feb 2018 15:36:39 +0000
Message-ID: <35075.patch.2efa808b28d1@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075/commits/2efa808b28d1bd54b11a7d3fce4029fb4695a1a3
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immediate effect: no need to do `meta.homepage = src.meta.homepage` anymore.
See the next patch.

Less immediate effect: you can now move `meta.license` or any other such thing
to the `src` attribute of your derivation and by doing so ban the accidental
downloading of the sources of softwares you blacklisted with check-meta.

In my opinion, moving most of `meta` into `src` makes sense. For instance,
`homepage` is an attribute of a source, not an attribute of a derivation.
---
 pkgs/stdenv/generic/make-derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index e8f78d7401f1..ef081c8cf1f7 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -232,6 +232,7 @@ rec {
               hasOutput = out: builtins.elem out outs;
             in [( lib.findFirst hasOutput null (["bin" "out"] ++ outs) )];
         }
+        // attrs.src.meta or {}
         // attrs.meta or {}
         # Fill `meta.position` to identify the source location of the package.
         // lib.optionalAttrs (pos != null) {
