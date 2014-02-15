From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "attribute `opam' missing" in configuration.nix
Date: Sat, 15 Feb 2014 14:39:38 +0000
Message-ID: <1749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1749
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install [OPAM](http://opam.ocamlpro.com/). Nix appears to have a package, or packages, for this:

```
# nix-env -qa 'opam'
opam-1.0.0
opam-1.1.0
```

I successfully installed `opam-1.1.0` by running `nix-env -i opam`.

Based on this, I added `pkgs.opam` to my `configuration.nix`. I've followed this pattern many times for other packages. However, with this one, `nixos-rebuild` tells me it can't find it. Specifically, after cutting down my configuration to just this:

```
{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda";

  environment = {
    systemPackages = [ pkgs.opam ];
  };
}
```

I get the error:

```
# nixos-rebuild build
building Nix...
building the system configuration...
error: attribute `opam' missing
(use `--show-trace' to show detailed location information)
```

(`--show-trace` is unenlightening.)

I suppose this means that `nixos-rebuild` is seeing a different package list to `nix-env -qa`.

The man page says that `nix-env -qa` shows "the derivations that are available for installation in the active Nix expression". It also tells me that the "active Nix expression" by default is `~/.nix-defexpr`. Through many levels of indirection this is a directory containing a directory called `channels` which contains, among other things, a `manifest.nix`. I assume this is the active Nix expression being referred to?

The manifest file looks like:

```
[ { meta = { }; name = "nixos-14.02pre39419.daa2827"; out = { outPath = "/nix/store/w6sfx2l69xl893dkci546azzjplf81j8-nixos-14.02pre39419.daa2827"; }; outPath = "/nix/store/w6sfx2l69xl893dkci546azzjplf81j8-nixos-14.02pre39419.daa2827"; outputs = [ "out" ]; system = "x86_64-linux"; type = "derivation"; } ]
```

and I'm running:

```
# nixos-version 
14.02pre39419.daa2827 (Baboon)
```

And considering that the names correspond in both, I would have thought that `nix-env` and NixOS are actually looking at the same list of packages. Hmm.

The actual list of packages appears to be in `/nix/store/nalz7sy2vp6rqfv8r2fi7pnp83ydm4fc-user-environment/nixos/nixpkgs/pkgs/top-level/all-packages.nix`.

This huge file contains, among other things:

```
opam_1_0_0 = callPackage ../development/tools/ocaml/opam/1.0.0.nix { };
opam_1_1 = callPackage ../development/tools/ocaml/opam/1.1.nix { };
opam = opam_1_1;
```

These are the only references to `opam` in that file. I assume these correspond to the two packages listed in `nix-env -qa`, and that tool cleverly omits the default version and just lists the first two.

(I tried adding `opam_1_1` to my `configuration.nix` instead, but this results in the same error.)

So it seems like a safe guess that this file is what `nix-env -qa` is using.

Now what is `nixos-rebuild` using? Specifically, the `pkgs` variable passed in to my function in `configuration.nix`: where does this come from? I don't know. The man pages `nixos-rebuild` and `configuration.nix` don't tell me. [The manual tells me that `configuration.nix` follows a "module" pattern.](http://nixos.org/nixos/manual/#idm140084688874544) This implies that my `configuration.nix` is itself in an `import` list somewhere else, but that just regresses the question to I-don't-know-where. It also says, "Usually, the packages you need are already part of the Nix Packages collection, which is a set that can be accessed through the function argument `pkgs`", but that doesn't really tell me which _version_ of the Nix Packages collection I'm using.

So I'm kinda stuck.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1749
