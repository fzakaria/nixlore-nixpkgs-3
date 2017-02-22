From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd-2.6: libressl patches.
Date: Wed, 22 Feb 2017 18:52:36 +0000
Message-ID: <23067.c281764715@nixpkgs.nixlore.dev>
In-Reply-To: <23067@nixpkgs.nixlore.dev>
References: <23067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23067#issuecomment-281764715
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, `fetchpach` does some normalization of the patches before hashing the content. It is intended for urls where patches can change slightly. If you provide the hash you got from `nix-prefetch-url`, the file has already been put into the nix store and due to the fact that `fetchpatch` (and also `fetchurl`) is a fixed output derivation, the content for the hash in the nix store is used instead of fetching and normalizing the patch. It fails on my machine because I didn't run `nix-prefetch-url` before.

Two solutions:

  1. Change the hash slightly and rebuild to get an error with the correct hash
  2. Use `fetchurl` instead of `fetchpatch` (preferred, hashes will stay the same and the patch shouldn't change because it comes from git)
