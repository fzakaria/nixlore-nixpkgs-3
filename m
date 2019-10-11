From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Fri, 11 Oct 2019 18:42:57 +0000
Message-ID: <70982.rc334126301@nixpkgs.nixlore.dev>
In-Reply-To: <70982.rc334095504@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev> <70982.rc334095504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334126301
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6011,7 +6011,10 @@ in {
>  
>    packet-python = callPackage ../development/python-modules/packet-python { };
>  
> -  pwntools = callPackage ../development/python-modules/pwntools { };
> +  pwntools = if isPy3k then
> +       callPackage ../development/python-modules/pwntools/python3.nix { }

Hmmm, this convention seems to be for the package version, not the supported Python version...

Example:
  * `pkgs/development/python-modules/pygobject/3.nix` for `pyobject@3.32.1`
  * `pkgs/development/python-modules/pygobject/default.nix` for `pyobject@2.28.6`
