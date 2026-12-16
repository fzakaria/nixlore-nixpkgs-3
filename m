From: "samooyo" <samooyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundry: 1.8.6 -> 1.10.0
Date: Wed, 16 Dec 2026 17:08:16 +0000
Message-ID: <590855.r6376286758@nixpkgs.nixlore.dev>
In-Reply-To: <590855@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855#pullrequestreview-6376286758
X-GitHub-Login: samooyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216170816.Tfulf14ewYNWaRN48NKW84wUCSoODVWwreYh5HK65vM@z>

Approved.

Thanks! 

I downloaded both `*-network-identity.json` files at that rev and confirmed their hashes match. `tempo-chainspec` searches the crate directory and every folder above it for these files, so copying them into the vendored crate is enough IMO

nit: `nix-update` won't touch the tempo rev or these two hashes. On a future bump that changes the tempo rev in `Cargo.lock`, the build would still succeed but quietly use the old identity files.
Maybe add a comment to say the URL rev must match the `tempo-chainspec` entry in `Cargo.lock`?

Reviewed-by: samooyo <samooyo@users.noreply.github.com>
