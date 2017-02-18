From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitit does not have rights in gitit home directory
Date: Sat, 18 Feb 2017 11:26:19 +0000
Message-ID: <22936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22936
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I created a container to host a gitit instance, but the wiki fails to start because it is now allowed to write to `var/lib/gitit/wiki/`:
```nix
{ port, MemoryHighMB, CPUShares, ... }:
{
  autoStart = false;
  config = { config, pkgs, ... }: {
    imports = [ <nixpkgs/nixos/modules/services/misc/gitit.nix> ];

    nixpkgs.config.allowUnfree = false;

    services.gitit = {
      enable = true;
      plugins = [];

      port = port;
      wikiTitle = "test";
      repositoryType = "git"; # Be explicit here
      requireAuthentication = "none"; # Its just for local use...
    };

    systemd.services.gitit.serviceConfig = {
      MemoryHigh = MemoryHighMB * 1024 * 1024;
      CPUShares  = CPUShares;
    };
  };
}
```
### Steps to reproduce

Use the above nix snippet and put `containers.gitit = import /path/to/snip.nix { pkgs = pkgs; CPUShares = 512; MemoryHighMB = 512; };` into the `configuration.nix`.

## Technical details

* System: 17.03pre101231.19a9099 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre101231.19a9099"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22936
