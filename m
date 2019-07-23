From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language package management tooling missing hashes
Date: Tue, 23 Jul 2019 12:19:14 +0000
Message-ID: <65275.c514185280@nixpkgs.nixlore.dev>
In-Reply-To: <65275@nixpkgs.nixlore.dev>
References: <65275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65275#issuecomment-514185280
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on adding data to what is essentially a belief right now.

I think you have to show that the derivation outputs are the same. For example `addressable-2.6.0` is used in 16 projects but has a dependency on public_suffix >= 2.0.2, < 4.0 . There are 5 different versions of `public_suffix` in the gist so potentially 5 different derivation outputs for the same `addressable-2.6.0` gem. Basically leafs are shared each level below rest is exponentially less likely to be.

That being said, the sharing also happens between multiple versions of nixpkgs. Having more granular derivations also allows to minimize rebuild on package updates, and minimize downloads from the user.

To really know we would need a big differential equation that balances build times, evaluation times and download times.

Actually I was missing the last step:

## 4. Use Nix as a project build system

In this scenario, there is no LPM. Nix has entirely replaced the LPM tooling. Nix is building each an every object of a project in it's own derivation and composing them all together. This is the ultimate incremental rebuild, and the ultimate memory and Nix evaluation hog.

An example of such implementation: https://github.com/nmattia/snack/

At that point you very much wish that Nix had an [Intentional Store](https://github.com/NixOS/rfcs/pull/17) to minimize rebuilds.
