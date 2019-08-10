From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-options-doc: expose Nix set and add asciidoc variant
Date: Sat, 10 Aug 2019 18:12:48 +0000
Message-ID: <66436.c520169211@nixpkgs.nixlore.dev>
In-Reply-To: <66436@nixpkgs.nixlore.dev>
References: <66436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66436#issuecomment-520169211
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that you have `./module.nix` with your own custom nixos modules you can now do:

```nix
{ pkgs }:

let
  eval = import (pkgs.path + "/nixos/lib/eval-config.nix") {
    baseModules = [
      ../module.nix
    ];
    modules = [];
  };
  options = pkgs.nixosOptionsDoc {
    options = eval.options;
  };

in {
  options = pkgs.writeText "my-nixos-options" ''
  = NixOS Options

  ${options.optionsAsciiDoc}
  '' ;
}
```

I'll post the result example :)
