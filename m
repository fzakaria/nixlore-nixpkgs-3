From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcde: use python3 eyeD3
Date: Fri, 21 Feb 2020 22:45:08 +0000
Message-ID: <80752.rc382841744@nixpkgs.nixlore.dev>
In-Reply-To: <80752.rc382838321@nixpkgs.nixlore.dev>
References: <80752@nixpkgs.nixlore.dev> <80752.rc382838321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80752#discussion_r382841744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18119,7 +18119,7 @@ in
>    aacgain = callPackage ../applications/audio/aacgain { };
>  
>    abcde = callPackage ../applications/audio/abcde {
> -    inherit (pythonPackages) eyeD3;
> +    inherit (python3Packages) eyeD3;

Technically, it seems like a python module as well: https://eyed3.readthedocs.io/en/latest/modules.html

I think people may want to use it that way and expect to find it in `pythonPackages`.
