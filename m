From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python buildEnv does not work for python packages outside of nixpkgs
Date: Wed, 17 Aug 2016 08:14:50 +0000
Message-ID: <17785.c240344106@nixpkgs.nixlore.dev>
In-Reply-To: <17785@nixpkgs.nixlore.dev>
References: <17785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17785#issuecomment-240344106
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're totally correct about needing a init.py file

its a **init**.py , not init.py. I did see you updated the repo correctly.

> Then I launch the shell with nix-shell --arg trivial <store path from earlier step> shell.nix
> and execute python3.5 -m trivial as you said, the command still fails.

`nix-shell -p /nix/store/qjznavzsh5c6gg1p22lb1a2ihky7xyk0-python3.5-trivial` gives you a working shell with the package, not the env. So building the `trivial` package is at least working correctly.

But, you want the environment in a `nix-shell`, and by passing the store path. Well, that doesn't seem to be working as you've shown so let's try to find out why.

I put the expressions and source path together into one `shell.nix` file.
```
$ cat shell.nix 


let
  pkgs = import <nixpkgs> {};
  trivial = 
      pkgs.python35Packages.buildPythonPackage {
        name = "trivial";
        src = ./sources/trivial;
        doCheck = false;
        meta = {
          homepage = "https://code.vitrostudios.com/phil/trivial";
          description = "Test python package";
        };
      };
in
(pkgs.python35.buildEnv.override {
  extraLibs = 
    [ 
      trivial
    ];
}).env
```
Running `nix-shell --run "python3 -m trivial"` gives you the application. So that works.

I have no idea why this isn't working actually. It seems as `trivial` is passed, since otherwise there should have been an error, but then again, it doesn't actually do anything with it.
