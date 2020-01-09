From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Thu, 09 Jan 2020 17:32:03 +0000
Message-ID: <76861.c572668712@nixpkgs.nixlore.dev>
In-Reply-To: <76861@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#issuecomment-572668712
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a simple full example of what's now possible (Edit: Which is pretty much what the test case does)

`config.nix`:
```nix
{ config, lib, pkgs, ... }: {
  options.some-submodule = lib.mkOption {
    type = lib.types.submodule [];
  };

  config.some-submodule = ./some-module.nix;
}
```

`some-module.nix`:
```nix
{ lib, ... }: {
  options.foo = lib.mkOption {
    default = false;
  };
}
```

```bash
$ nix-instantiate --eval nixos --arg configuration ./config.nix -A config.some-submodule.foo
false
```
