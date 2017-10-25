From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Names of Language Specific Packages (such as nodePackages)
Date: Wed, 25 Oct 2017 17:44:03 +0000
Message-ID: <30785.c339412390@nixpkgs.nixlore.dev>
In-Reply-To: <30785@nixpkgs.nixlore.dev>
References: <30785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30785#issuecomment-339412390
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like there's no way to find js-beautify on https://nixos.org/nixos/packages.html

We do not recurse into all package sets, i.e., we do not apply the following function to every package set:
```nix
  # Applying this to an attribute set will cause nix-env to look
  # inside the set for derivations.
  recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
```
> Another issue is that when you delete them, a name is actually assigned to them. In the case of js-beautify it is given a name of: node-js-beautify. You can find this out by doing nix-env -q --installed.

The name `node-js-beautify` is simply the name of the derivation. It does not magically appear, its just that there isn't a mapping from name to attribute for all derivations because we do not look for all (possible) derivations.

> Could it be possible to build a on-disk search index data structure into the nixpkgs repository (auto updated by the CI system) that can be loaded into memory at once and searched?

I'm pretty sure that's not going to be accepted.

If you want something like this, you could create a separate tool / database for it, just as was done with [`nix-index`](https://github.com/bennofs/nix-index). In this case, you could write a Nix expression that does recurse into every attribute set (i.e., map `recurseIntoAttrs` to each attribute set recursively), and then use `nix-env` to evaluate it to obtain the names and paths. You may want to cache that result then somewhere.
