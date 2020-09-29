From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Tue, 29 Sep 2020 21:09:15 +0000
Message-ID: <53458.c700991202@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-700991202
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a problem, here's a repro that works after https://github.com/NixOS/nixpkgs/pull/82751:
```nix
with import ./lib;
evalModules {
  modules = [({ lib, ... }: {
    options.value = lib.mkOption {
      type = lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
        options.nameValue = lib.mkOption {
          default = name;
        };
      }));
    };

    config.value.x = {
      _module.args.name = "y";
    };

  })];
}
```
