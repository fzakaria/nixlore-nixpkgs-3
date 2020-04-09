From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Thu, 09 Apr 2020 15:42:43 +0000
Message-ID: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the [nixpkgs manual](https://nixos.org/nixpkgs/manual/#ssec-go-modules), the default function to package a Go application is `buildGoModule` (since the release 19.03). This function creates one derivation to fetch all dependencies. This is really convenient to use since we only have to provide one hash: the hash of a directory containing all of these dependencies.

However, it has several drawbacks:
- long term reproducibility is harder to achieve because we don't know exactly what sources (revision/checksum) are used by this application (sources mirroring is harder)
- source dependencies are not shared across packages
- users can not know the source dependencies of a package

There is also a [Nix issue](https://github.com/NixOS/nix/issues/2270) to restrict fixed-output derivations: it would no longer be possible to create these kind derivations.


We have another function which is `buildGoPackage`. To use it, we first need to run a tool to generate a derivation per dependency. This is less convenient to use, but cleaner since we are exposing all dependencies, and not only a blob of sources. Unfortunately, this function is tagged as "legacy" in the manual:(

So, I think it would be better to:
1. recommend `buildGoPackage` to package Go applications,
2. and if `buildGoPackage` doesn't work, then fallback to `buildGoModule`.

I think the `buildGoModule` is a really nice function to quickly package an application. It has to be in the nixpkgs manual, but we should avoid it to package applications in nixpkgs.

I don't know how could I proceed on this. Should I "just" create a PR to upload the manual? WDYT?

Note this could also be applied to buildRustPackage versus Carnix/Crate2Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84826
