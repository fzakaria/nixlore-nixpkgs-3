From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: use python3 if possible
Date: Sun, 19 Apr 2020 06:53:54 +0000
Message-ID: <84599.c616059085@nixpkgs.nixlore.dev>
In-Reply-To: <84599@nixpkgs.nixlore.dev>
References: <84599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84599#issuecomment-616059085
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have declared `nodePackages = pkgs.nodePackages_13_x` in my overlays.
There is no `npm` in `nodePackages_13_x`.
This is inconvenient, especially if i don't want to have npm in my nodePackages at all.
```console
tutnix ~ 
% nixos-rebuild test
building Nix...
building the system configuration...
error: attribute 'npm' missing, at /home/alab/ws/nixpkgs/nixos/modules/programs/npm.nix:19:19
(use '--show-trace' to show detailed location information)
tutnix ~ 
% nix-build \<nixpkgs\> --no-out-link --no-build-output -A nodePackages.npm
error: attribute 'npm' in selection path 'nodePackages.npm' not found
tutnix ~ 
% nix-build \<nixpkgs\> --no-out-link --no-build-output -A nodePackages_10_x.npm
/nix/store/6mkiyvgphqahlzvj6w4f95qpal5jp1gd-node_npm-6.14.4
tutnix ~ 
% nix-build \<nixpkgs\> --no-out-link --no-build-output -A nodePackages_12_x.npm
error: attribute 'npm' in selection path 'nodePackages_12_x.npm' not found
tutnix ~ 
% nix-build \<nixpkgs\> --no-out-link --no-build-output -A nodePackages_13_x.npm
error: attribute 'npm' in selection path 'nodePackages_13_x.npm' not found
```
