From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Sat, 08 Jun 2019 16:08:00 +0000
Message-ID: <62832.c500135970@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-500135970
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to use [`nixpkgs.pkgs`](https://nixos.org/nixos/options.html#nixpkgs.pkgs) as well which sets `_module.args.pkgs`, so each module will use the `pkgs` value declared here. Or in other words whenever you have `{ pkgs, ... }:` in a module, `pkgs` will be equal to the value of `nixpkgs.pkgs`.

On my local setup the pinning looks like this:
``` nix
# ~/nixos-config/nixos.nix
{ config, ... }:
let
  nixpkgs = builtins.fetchTarball {
    url = https://github.com/NixOS/nixpkgs/archive/hash-of-the-commit-to-pin.tar.gz;
    sha256 = "checksum";
  };
in {
  # no need to inject `nixpkgs.overlays` here, this will be done by NixOS
  nixpkgs.pkgs = import "${nixpkgs}" {
    inherit (config.nixpkgs) config;
  };

  nix.nixPath = [ "nixpkgs=${nixpkgs}" ];
}
```
More information can be found at [`<nixpkgs/nixos/modules/misc/nixpkgs.nix>`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix).

Does  this help?
