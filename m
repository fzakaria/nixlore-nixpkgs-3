From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon.nix: Add option nix.registry
Date: Sat, 12 Feb 2022 09:43:46 +0000
Message-ID: <84125.c1037092854@nixpkgs.nixlore.dev>
In-Reply-To: <84125@nixpkgs.nixlore.dev>
References: <84125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84125#issuecomment-1037092854
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @edolstra 

I'm using NixOS 21.11 and Nix 2.4. I'd like to globally pin the nixpkgs flake to the same version as my system.

```nix
{
  # ...
  nix.registry.nixpkgs.flake = pkgs;
}
```

But this causes an error:

```
$ nixos-rebuild test                                                                                                                                                                     
building Nix...
building the system configuration...
error: attribute 'outPath' missing

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/misc/nix-daemon.nix:522:27:

          521|                 ({ type = "path";
          522|                    path = config.flake.outPath;
             |                           ^
          523|                  } // lib.filterAttrs
(use '--show-trace' to show detailed location information)
```

Is the documentation out of date or am I doing something wrong?
