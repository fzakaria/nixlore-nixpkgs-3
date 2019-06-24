From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch doesn't notice changes to other arguments
Date: Mon, 24 Jun 2019 16:38:26 +0000
Message-ID: <48567.c505086841@nixpkgs.nixlore.dev>
In-Reply-To: <48567@nixpkgs.nixlore.dev>
References: <48567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48567#issuecomment-505086841
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of persistence: I suggested a change to the fixed-output mechanics on IRC which would make them more intuitive and fix the fetchpatch problem. My proposition would be to handle FO derivations just the same as regular derivations (i.e. hashing based on inputs), and then just check the output against the provided hash (but not using that hash for the `$out` name, or maybe only using it as an alias).

That way the usual nix semantics apply: If you change an input (`curl`, `patchutils`, `url`, `excludes` etc.) the derivation is rebuilt. The hash is still checked though, containing the impurity. A simple `nix-review` could check if a change invalidated any hashes.

The counter arguments were

1) this would blow up the nix cache, since every change to e.g. `git` would generate a whole bunch of now distinct fixed output derivations. That should be fixable with deduplication.
2) it may get hydra ratelimited/banned on upstream platforms, since it would refetch all sources every now and then

(2) probably makes this infeasible :/
