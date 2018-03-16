From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Fri, 16 Mar 2018 11:46:59 +0000
Message-ID: <33903.c373690009@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#issuecomment-373690009
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Unfortunately, I am not in the lua/torch business anymore, its OK to change the code as you like.

My attempt was to wrap rocs package manager to make it possible to install lua packages one-by-one with nix. I came to some degree of success by learning how to simulate PYTHONPATH behavior - the trick is to fill `rocs_trees` variable in the config.lua and pass that config to rocks. Things goes complicated because we have to flattern the dependency tree, both for compile-time and for runtime, thats why `luadeps_` and `luadeps` appeared in code.

Variables you have mentioned is used to set the output locations for rocks, so they probably shouldn't be changed to set up the input.

If I remember correctly, the lua.h file came from the `lua` dependency of `luarocks` package:
```
            rocks_trees = {
                 { name = [[system]], root = [[${luarocks}]] }   <-------- here
               ${lib.concatImapStrings (i : dep :  ", { name = [[dep${toString i}]], root = [[${dep}]] }") luadeps_}
            };
```
This way we pass the same lua to all the torch packages. My suggestion here is to figure out what is wrong with `luarocks` package. Please note the following place:
```
    luarocks = default_luarocks.override {
      inherit lua;
    };
```
Here we change lua interpeter from the default version to the special `luajit` version (lua argument actually contains `luajit` because it is altered in `all-package.nix`). All torch packages use this flavor of lua, they wont work with latest vanilla interpreter.

`nix-build -A torchPackages.optim nixpkgs` worked for me, but my nixpkgs is quite old at the moment.
