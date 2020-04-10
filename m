From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Behaviour of .env in regards to buildDepends changed in 20.03
Date: Fri, 10 Apr 2020 02:41:48 +0000
Message-ID: <84070.c611849249@nixpkgs.nixlore.dev>
In-Reply-To: <84070@nixpkgs.nixlore.dev>
References: <84070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84070#issuecomment-611849249
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codygman 
> Side question: how did you print the result of `addBuildDepends` in the context of your actual package?

So I created a small nix file something like:

file.nix
```
let
  pkgs = import (fetchGit (import ./pkgs.nix)) { };

  drv = pkgs:
    pkgs.haskell.lib.addBuildDepends
      (pkgs.haskellPackages.callCabal2nix "minimal-env-issue" ./. {})
      (with pkgs.haskellPackages; [ ghcid ] ++ (with pkgs; [ minio ]));

  drvFix = pkgs:
    pkgs.haskell.lib.addBuildTools
      (pkgs.haskellPackages.callCabal2nix "minimal-env-issue" ./. {})
      (with pkgs.haskellPackages; [ ghcid ] ++ (with pkgs; [ minio ]));
in
{
  inherit drv drvFix;
}
```

Then:
```
nix repl file.nix
> (drv.env.buildInputs ++ drv.env.nativeBuildInputs)
... output printed here ...
```
