From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve documentation on how to generate NixOS ISO
Date: Fri, 19 May 2017 16:25:26 +0000
Message-ID: <21840.c302749017@nixpkgs.nixlore.dev>
In-Reply-To: <21840@nixpkgs.nixlore.dev>
References: <21840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21840#issuecomment-302749017
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back on the topic, I was attempting to build a minimal-cd with a new user with this file (configuration.nix):

    { pkgs, config, ... }:
    
    {
      # based on cd-minimal
      imports = [
        modules/installer/cd-dvd/installation-cd-minimal.nix
      ];
    
      services.time.timeZone = "Europe/Paris";
    }


I cloned the latest nixpkgs from github in a directory named `nixpkgs`, and then I moved `configuration.nix` to `nixpkgs/nixos/`, then I run:

    $ cd nixpkgs/nixos
    $ nix-build -A config.system.build.isoImage -I nixos-config=configuration.nix

This fails with:
**error: The option `services.time` defined in `dir/nixpkgs/nixos/configuration.nix` does not exist.**

@vcunat 

> You want to use your own and import that ISO config into it (via imports = [ ...]).

To me it seems it is not that simple
