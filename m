From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module "cupsex" is missing - HPLIP printing doesn't work.
Date: Wed, 14 Dec 2016 08:08:14 +0000
Message-ID: <21084.c266969471@nixpkgs.nixlore.dev>
In-Reply-To: <21084@nixpkgs.nixlore.dev>
References: <21084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21084#issuecomment-266969471
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toogley the package at that revision is working properly. Can you share store path (the big hash)?
```
$ nix-build '<nixos>' -A hplip
```
you might have to replace `nixos` with `nixpkgs`.

I get `/nix/store/rf43wgjnj77q17wqlvcjb5zbabfxhi92-python2.7-hplip-3.16.5`. Note the name of the package, that's a mistake on my side when I converted the expression to `mkPythonDerivation`. Therefore, if you've installed the package with `nix-env` it won't upgrade it because the package name has changed.
