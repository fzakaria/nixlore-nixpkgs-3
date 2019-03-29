From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump patchelf to 0.10
Date: Fri, 29 Mar 2019 17:39:30 +0000
Message-ID: <58518.c478087212@nixpkgs.nixlore.dev>
In-Reply-To: <58518@nixpkgs.nixlore.dev>
References: <58518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58518#issuecomment-478087212
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Well the package isn't special per-se, it's just that there's a *lot* of things that depend on `patchelf`. We put such changes on staging to reduce total amounts of rebuilds of those lots of things, so we can bunch such updates together.
2. One of the most basic libraries, one almost every package uses is libc. musl is an alternate implementation of it, focusing on it being very small, very useful for embedded stuff. You can build musl versions through `pkgsMusl`: `nix-build -A pkgsMusl.patchelf`
3. Output would be nice yeah, just to get a sense of why it's failing.

1. `nix-env -f. -iA patchelfUnstable`, but I usually just `nix-build -A patchelfUnstable` and then use `result/bin/..` to test things, then I don't need to install anything
2. We shouldn't drop it completely, because lots of things use `patchelfUnstable`, which would all fail if we removed it. In the future we might change `patchelfUnstable` to point to a new unstable version (without updating the normal `patchelf`).

One of the major things this PR needs is to figure out what other packages start failing to build with the newer version. For this I think it would be nice to add a hydra jobset. This might take a while to get merged :)

Ping @edolstra @domenkozar @dtzWill @Ericson2314 @jtojnar (people who are relevant for hydra jobs, and/or know a lot about staging stuff)
