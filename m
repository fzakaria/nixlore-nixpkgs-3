From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer package is broken
Date: Thu, 14 Jan 2016 12:04:56 +0000
Message-ID: <12362.c171627370@nixpkgs.nixlore.dev>
In-Reply-To: <12362@nixpkgs.nixlore.dev>
References: <12362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12362#issuecomment-171627370
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, packages can be installed seamlessly, but with NixOS modules it can get tricky, because we need to "remove" existing module from the configuration tree and I don't know any way to do this.

Example configuration for overriding packages with ones from another channel:
```
{ config, pkgs, ... }:
  let unstablePkgs = import <nixos-unstable> { };
  in {
    nixpkgs.config.packageOverrides = self: {
      teamviewer = unstablePkgs.teamviewer;
    };
  }
```
For non-overlapping (non-existent in your current channel) or your custom NixOS modules:
```
{ config, pkgs, ... }:
  {
    require = [ <nixos-unstable/nixos/modules/services/new-module.nix> ];
  }
```
For replacing existing NixOS modules (as in your case) I would recommend to instead make your own `nixpkgs` tree and pick needed patches with `git`:
```
git clone -b nixos-15.09 https://github.com/NixOS/nixpkgs-channels nixpkgs
cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git cherry-pick <commit-1> <commit-2> <commit-3> # cherry-pick needed updates from unstable
nixos-rebuild switch -I nixpkgs=$(pwd)
```
