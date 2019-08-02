From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Fri, 02 Aug 2019 14:22:44 +0000
Message-ID: <64047.rc310154333@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc309940536@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc309940536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r310154333
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4660,6 +4660,11 @@ in {
>      inherit (pkgs) pkgconfig;
>    };
>  
> +  wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {
> +    inherit (pkgs) pkgconfig;

The reason why we need to explicitly pass things from `pkgs` is because the `callPackage` defined in python-packages.nix
https://github.com/NixOS/nixpkgs/blob/b9a7c07319a249d6d70447e1dcdad9419e61d7cc/pkgs/top-level/python-packages.nix#L23
will only substitute arguments from `self` (aka `pythonPackages`) and not from `pkgs`.
