From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi: fixes bad patch hash
Date: Sat, 28 Mar 2020 23:21:08 +0000
Message-ID: <83535.c605532669@nixpkgs.nixlore.dev>
In-Reply-To: <83535@nixpkgs.nixlore.dev>
References: <83535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83535#issuecomment-605532669
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you are correct about the cache. The whole nix store is a giant cache. And both fetchurl and fetchpatch are based on **fixed-output derivations**. This is a special type of derivation where Nix will allow network access, but require the output hash to be known in advance, and after that it will use the hash to address the output in the store.

About how to prevent such problems: It's a bit difficult. If you change an expression (for example the version), you should probably try to replace the hashes that could depend on it with 00000...
For fetchurl and fetchpatch I think there is no solution that allows detecting those mismatches without testing for it.
