From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Sat, 20 Jun 2020 22:50:24 +0000
Message-ID: <83171.c647053864@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-647053864
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to build my testcase:
```nix
{ nixpkgs ? <nixpkgs> }:
(
  import "${nixpkgs}/nixos/lib/eval-config.nix" {
    modules = [
      (
        { config, pkgs, lib, ... }: {
          fileSystems."/".device = "x";
          boot.loader.grub.device = "nodev";

          users.users.root = {
            password = "notsecret";
            shell = pkgs.bashInteractive;
          };
          users.mutableUsers = false;
        }
      )
    ];
  }
).config.system.build.toplevel
```
It was `mutableUsers` that I still had on. I'll call this a day but may investigate tomorrow further.
