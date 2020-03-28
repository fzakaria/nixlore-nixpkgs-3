From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi: fixes bad patch hash
Date: Sat, 28 Mar 2020 22:58:46 +0000
Message-ID: <83535.c605530823@nixpkgs.nixlore.dev>
In-Reply-To: <83535@nixpkgs.nixlore.dev>
References: <83535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83535#issuecomment-605530823
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that you copied the hash over from the fetchurl? fetchpatch normalizes the patch and hashes it afterwards, so using fetchpatch will result in a different result than using fetchurl. The hash in the old derivation matches the one from `nix-prefetch-url https://paste.sr.ht/blob/1cbddafac3806afb203940c029e78ce8390d8f49`.

In other words: Are you sure the fetchpatch hash was correct at some point?
