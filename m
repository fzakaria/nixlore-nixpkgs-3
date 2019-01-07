From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Mon, 07 Jan 2019 08:51:15 +0000
Message-ID: <53458.c451863040@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-451863040
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@furrycatherder yeah, nasty bug. I've combined your example into one file:
```
with import <nixpkgs> {};
let

  option = lib: lib.mkOption {
    type = with lib.types; attrsOf (submodule {});
  };

  module = { config, lib, ... }: {
    options.o1 = option lib;
    options.o2 = option lib;
  };

  configuration = { config, ... }: {
    o1.a = {};

    o2.a = config.o1.a;
    # counterintuitive, but same as
    #o2.a = {
    #  _module.args.name = "a";
    #};

    # Causes infinite recursion
    #o1.b = config.o2.a;
  };

in with lib.evalModules {
  modules = [
    module
    configuration
  ];
};
config
```
And result of invocation:
```
$ nix eval '(import ./test.nix)' --json | jq
{
  "_module": {
    "args": {},
    "check": true
  },
  "o1": {
    "a": {
      "_module": {
        "args": {
          "name": "a"
        },
        "check": true
      }
    }
  },
  "o2": {
    "a": {
      "_module": {
        "args": {
          "name": "aa"
        },
        "check": true
      }
    }
  }
}
```
I can't think of what exactly is wrong here. Surely, `name` shouldn't merge. But should this code pattern be allowed at all? cc @nbp
