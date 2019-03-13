From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Wed, 13 Mar 2019 17:07:23 +0000
Message-ID: <56540.c472516321@nixpkgs.nixlore.dev>
In-Reply-To: <56540@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#issuecomment-472516321
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 i have an interest in cross compiling for 32-bit arm (armv7), doing:
```
nix build -f . pkgsCross.armv7l-hf-multiplatform.ripgrep
```
breaks because Rust doesn't recognize the triple `armv7l-unknown-linux-gnueabihf`, but is _does_ recognize `armv7-unknown-linux-gnueabihf` (no l). my whole wanting rust-cross-compilation is for this target so I'd like to be able to get that working before this merges, should I:

1. somewhere within buildRustPackage take that triple and remove the `l` when giving it to rust
2. add a new entry in `pkgsCross`
3. ???

if you think no. 2 is preferable, how do I do that? the entire layout of `pkgsCross` is a mystery to me.

EDIT: less of a mystery, after knowing it's in `pkgs/top-level/stage.nix`. I added my own target but had to add this as a cpu type:
```diff
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6947d41419e..c029d6a1914 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -76,6 +76,7 @@ rec {
     armv7r   = { bits = 32; significantByte = littleEndian; family = "arm"; version = "7"; };
     armv7m   = { bits = 32; significantByte = littleEndian; family = "arm"; version = "7"; };
     armv7l   = { bits = 32; significantByte = littleEndian; family = "arm"; version = "7"; };
+    armv7    = { bits = 32; significantByte = littleEndian; family = "arm"; version = "7"; };
     armv8a   = { bits = 32; significantByte = littleEndian; family = "arm"; version = "8"; };
```
