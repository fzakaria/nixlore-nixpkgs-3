From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Fri, 11 Oct 2019 17:25:30 +0000
Message-ID: <70982.rc334095504@nixpkgs.nixlore.dev>
In-Reply-To: <70982.patch.387b8c3b1d19@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev> <70982.patch.387b8c3b1d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334095504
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

probably want to call this 3.nix, follows the convention for most other packages
```suggestion
       callPackage ../development/python-modules/pwntools/3.nix { }
```
