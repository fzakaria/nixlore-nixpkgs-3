From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-cryptonite does not work on older CPUs
Date: Sat, 07 Mar 2020 03:18:16 +0000
Message-ID: <81915.c596040252@nixpkgs.nixlore.dev>
In-Reply-To: <81915@nixpkgs.nixlore.dev>
References: <81915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81915#issuecomment-596040252
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we conditionally disable AES-NI with CPP?

I don't think this will necessarily help with Nixpkgs.

If a hydra builder builds it with AES-NI and that package gets into the shared nix cache, users without recent CPUs will get hard-to-debug errors when trying to use it.

However, if a hydra builder builds it witout AES-NI and that package gets into the shared nix cache, users with recent CPUs will have worse performance.

Nixpkgs should probably default to either disabling or enabling it by default, not letting it be decided by the CPU on the hydra builder that just happens to get to it.

----------------------------------

Here are a couple other packages I found by grepping that deal with AES-NI:

- https://github.com/NixOS/nixpkgs/blob/4f69262c190845ca36de255e857d8b54e2faf4b4/pkgs/tools/misc/cpuminer-multi/default.nix#L2

    This defaults to compiling with aes-ni support.

- https://github.com/NixOS/nixpkgs/blob/4f69262c190845ca36de255e857d8b54e2faf4b4/pkgs/tools/networking/i2pd/default.nix#L4

    This defaults to compiling without aes-ni support.

- https://github.com/NixOS/nixpkgs/blob/4f69262c190845ca36de255e857d8b54e2faf4b4/pkgs/tools/networking/strongswan/default.nix#L75

    This enables aes-ni if on x86_64.
