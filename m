From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use nvidia_x11 from different channel on 1809
Date: Fri, 26 Oct 2018 08:39:38 +0000
Message-ID: <49139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49139
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want to use the latest nvidia drivers from master/unstable on 1809 without switching to unstable entirely.

I tried specifying it like I do with many other packages from unstable but it does not work. Using the same package from 1809 (pkgs.kernelPackages.nvidia_x11) works perfectly. There's no documentation about this that I am aware of.
@eadwu Do you know how to do this? I followed your work on getting the new 4xx.xx drivers into nixpkgs and would like to use those now without switching to unstable entirely.

### Steps to reproduce
`
let
  unstable = import <nixos-unstable> {config = config.nixpkgs.config;};
in {
services.xserver.videoDrivers = [ unstable.kernelPackages.nvidia_x11  ]
};
`
<pre>
$ nixos-rebuild switch
error: infinite recursion encountered, at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:336:9
</pre>

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.932.09195057114, nixos-unstable"`
 - channels(val): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49139
