From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Mon, 14 Oct 2019 16:41:20 +0000
Message-ID: <70982.rc334568629@nixpkgs.nixlore.dev>
In-Reply-To: <70982.rc334095504@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev> <70982.rc334095504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334568629
X-GitHub-Login: jonringer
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

currently you have default.nix for the python2 version, but it should be for the one which is expected to be bumped which is the python3 version.

Essentialy what is being asked is:
```
python3.nix -> default.nix
default.nix -> 2.nix
```
