From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add HaskellNet-SSL
Date: Fri, 15 Aug 2014 14:29:49 +0000
Message-ID: <3613.c52311821@nixpkgs.nixlore.dev>
In-Reply-To: <3613@nixpkgs.nixlore.dev>
References: <3613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3613#issuecomment-52311821
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, please point me to some instruction how to use this `HaskellNetSSL` thing while waiting for it to get into NixOS.

I have tried installing it to my profile

```
nix-env -f . -iA pkgs.haskellPackages.HaskellNetSSL
```

(as per the [manual](http://nixos.org/nixpkgs/manual/#chap-quick-start)), but `cabal configure` is still failing:

> cabal: At least the following dependencies are missing:
> HaskellNet >=0.3.1, HaskellNet-SSL >=0.2.4

The method described in this [wiki page](https://nixos.org/wiki/Haskell#Maintaining_your_own_set_of_additional_Haskell_packages) worked for `HaskellNet`, but doesn't work for `HaskellNetSSL` because `HaskellNetSSL` depends on `HaskellNet`, which is not in NixOS yet.
