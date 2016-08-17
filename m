From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python buildEnv does not work for python packages outside of nixpkgs
Date: Wed, 17 Aug 2016 07:37:43 +0000
Message-ID: <17785.c240336598@nixpkgs.nixlore.dev>
In-Reply-To: <17785@nixpkgs.nixlore.dev>
References: <17785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17785#issuecomment-240336598
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh You're totally correct about needing a **init**.py file and that worked for me. I have edited the trivial repo to include it. There is still something weird going on though, I hope it's just an error on my part.

If you split the build process into two steps, first a step using nix-build and a second step to launch the nix-shell with a python environment, then the import fails.

So modifying my opening post's steps, changing default.nix contents to be:
```
{ trivial_src }:

let
  pkgs = import <nixpkgs> {};
  jobs = {
    trivial = 
      pkgs.python35Packages.buildPythonPackage {
        name = "trivial";
        src = trivial_src;
        doCheck = false;
        meta = {
          homepage = "https://code.vitrostudios.com/phil/trivial";
          description = "Test python package";
        };
      };
  };
in jobs
```
and also creating a shell.nix file with the contents:
```
{ trivial }:

let
  pkgs = import <nixpkgs> {};
in
(pkgs.python35.buildEnv.override {
  extraLibs = 
    [ 
      trivial
    ];
}).env
```
If I execute `nix-build --arg trivial_src ./sources/trivial default.nix` I get path to the store as an output.
Then I launch the shell with `nix-shell --arg trivial <store path from earlier step> shell.nix`
and execute `python3.5 -m trivial` as you said, the command still fails. Same with launching python and importing trivial, which as far as I know would work if I was using virtualenv.

Of course the difference here is I am passing the value for extraLibs through the nix-shell command line versus it being defined in the same nix expression. So that must be the root of the problem.
