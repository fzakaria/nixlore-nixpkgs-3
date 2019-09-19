From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Thu, 19 Sep 2019 17:10:34 +0000
Message-ID: <68897.c533224354@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#issuecomment-533224354
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Well, you already don't need `nixos-rebuild` since you can build the top-level system derivation and then run its switch-to-configuration script, e.g.
```
$ nix build .:nixosConfigurations.vyr.config.system.build.toplevel
$ ./result/bin/switch-to-configuration test
```
which is just what `nixos-rebuild` does.

Edit: or indeed
```
$ nix run .:nixosConfigurations.vyr.config.system.build.toplevel -c switch-to-configuration test
```
as you suggested.
