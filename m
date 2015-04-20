From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkIf is broken, modules get unexpected arguments
Date: Mon, 20 Apr 2015 21:33:06 +0000
Message-ID: <7488.c94574535@nixpkgs.nixlore.dev>
In-Reply-To: <7488@nixpkgs.nixlore.dev>
References: <7488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7488#issuecomment-94574535
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, it's just a boolean.

The minimal `configuration.nix` that breaks on master:

```
{lib, config, ...}: with lib;
{

    fileSystems."/" = { fsType = "tmpfs"; };
    boot.loader.grub.device = "/dev/sda";

    nixpkgs.config = {
      packageOverrides = mkIf false (pkgs: {});
    };

}
```
