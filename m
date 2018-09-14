From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Fri, 14 Sep 2018 07:59:23 +0000
Message-ID: <46032.c421264848@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-421264848
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akamaus
Here is the complete log:
[pytorch.log](https://github.com/NixOS/nixpkgs/files/2382455/pytorch.log)

And the shell.nix file:
```
{ bootstrap ? import <nixpkgs> {} }:
let 
    pkgs_source = bootstrap.fetchFromGitHub 
        owner = "akamaus";
        repo = "nixpkgs";
        rev = "master-pytorch-fix";
        sha256 = "1a12d4lzbs4f7rphc1zkjsmz4iv4ldazrf5jhmjby92pn05mqs79";
      };
    overlays = [];
    config = {
      allowUnfree = true;
      cudaSupport = true;
    };
    pkgs = import pkgs_source {inherit overlays; inherit config;};
    py = pkgs.python3.buildEnv.override {
      extraLibs =  with pkgs.python3Packages;
        [
         pytorch
        ];
      ignoreCollisions = true;};
in
  pkgs.stdenv.mkDerivation {
    name = "sh-env";
    buildInputs = [py];
    shellHook = ''
      export LANG=en_US.UTF-8
      export PYTHONIOENCODING=UTF-8
    '';
  }

```
I suppose that I am doing something wrong, but I can't figure out what.
