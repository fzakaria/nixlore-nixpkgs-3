From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem: tarballs.nixos.org is too helpful
Date: Sun, 09 Sep 2018 16:06:42 +0000
Message-ID: <46432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46432
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When a source URL changes, but the fixed-output hash remains constant, Nix would normally download the URL again, and verify it against the hash. But with tarballs.nixos.org in place, it will just download the file from the cache, and never validate that it corresponds to the real-world resource behind the URL.

### Steps to reproduce

1. Get a file into tarballs.nixos.org.
1. Create a fetchurl derivation with the same hash, but an URL that doesn't have this content at all.
1. See how Nix just gets the content from tarballs.nixos.org and never notices that the URL is wrong.

## Technical details

In #45952 we saw that the `racket` version was bumped, but the `sha256` of the `-minimal` override wasn't, which resulted in producing a `racket-minimal-7.0` derivation built from 6.12 source.

If it weren't for `tarballs.nixos.org` providing the file based on hash alone, hydra would have discovered that the resource behind the new URL didn't match the hash and the mistake wouldn't have been merged.

Having a purely content-addressable cache is obviously an advantage, but how can we get that while still detecting when the cache is too helpful?

Should e.g. the Racket package verify which version it built, by querying `racket --version` as part of the derivation?

Or is the content-adressable cache a mistake, and getting the paths from fixed-output derivations from hydra is good enough?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46432
