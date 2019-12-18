From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Wed, 18 Dec 2019 21:38:06 +0000
Message-ID: <75031.c567224347@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-567224347
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`specialArgs` seem to disappear when using type merge.

When commenting out the first or second module, it works as expected, but:
```
let pkgs = import ./. {}; in

(pkgs.nixos [

  ({lib, ...}: {
    options.foo = lib.mkOption { type = lib.types.submoduleWith {
      specialArgs.myArg = "first";
      modules = [({myArg,...} : { options.theArg = lib.mkOption { default = myArg; }; })];
    }; };
    config.foo = {};
  })

  ({lib, ...}: {
    options.foo = lib.mkOption { type = lib.types.submoduleWith {
      specialArgs.myArg = "second";
      modules = [({myArg,...} : { options.theArg2 = lib.mkOption { default = myArg; }; })];
    }; };
  })

  ({lib, ...}: { config.foo = {}; })
  ]).config.foo.theArg
```
```
$ nix-instantiate --eval ./specialargs-test.nix --json --show-trace
error: while evaluating the attribute 'config.foo.theArg' at undefined position:
while evaluating anonymous function at /home/user/h/nixpkgs/lib/modules.nix:75:45, called from undefined position:
while evaluating the attribute 'value' at /home/user/h/nixpkgs/lib/modules.nix:332:9:
while evaluating the option `foo.theArg':
while evaluating the attribute 'isDefined' at /home/user/h/nixpkgs/lib/modules.nix:369:5:
while evaluating the attribute 'values' at /home/user/h/nixpkgs/lib/modules.nix:358:9:
while evaluating anonymous function at /home/user/h/nixpkgs/lib/modules.nix:354:19, called from /home/user/h/nixpkgs/lib/modules.nix:354:14:
while evaluating the attribute 'value._type' at /home/user/h/nixpkgs/lib/modules.nix:450:73:
while evaluating the attribute 'value.content' at /home/user/h/nixpkgs/lib/modules.nix:511:14:
while evaluating the attribute 'default' at /home/user/h/nixpkgs/specialargs-test.nix:8:67:
while evaluating the module argument `myArg' in ":anon-1:anon-1":
while evaluating the attribute '_module.args.myArg' at undefined position:
attribute 'myArg' missing, at /home/user/h/nixpkgs/lib/modules.nix:163:28

```
