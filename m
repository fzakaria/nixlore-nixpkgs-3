From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports_shutil_get_terminal_size: 1.0 -> 2018-06-30
Date: Sun, 01 Jul 2018 23:15:24 +0000
Message-ID: <42840.rc199364786@nixpkgs.nixlore.dev>
In-Reply-To: <42840.patch.091dc80993ac@nixpkgs.nixlore.dev>
References: <42840@nixpkgs.nixlore.dev> <42840.patch.091dc80993ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42840#discussion_r199364786
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix b/pkgs/development/python-modules/backports_shutil_get_terminal_size/default.nix
> @@ -1,26 +1,35 @@
> [...]
>    };
>  
>    checkInputs = [
>      pytest
>    ];
>  
> -  meta = {
> +  meta = with stdenv.lib; {

`with lib;`
