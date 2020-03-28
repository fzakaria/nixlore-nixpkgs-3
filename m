From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.zetup: fix build
Date: Sat, 28 Mar 2020 06:11:59 +0000
Message-ID: <83570.rc399625811@nixpkgs.nixlore.dev>
In-Reply-To: <83570.rc399625652@nixpkgs.nixlore.dev>
References: <83570@nixpkgs.nixlore.dev> <83570.rc399625652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83570#discussion_r399625811
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zetup/default.nix b/pkgs/development/python-modules/zetup/default.nix
> @@ -11,11 +11,10 @@ buildPythonPackage rec {
> [...]
>  
> -  # Python 3.7 compatibility
> -  # See https://github.com/zimmermanncode/zetup/pull/1
> +  # Python 3.8 compatibility
>    postPatch = ''
>      substituteInPlace zetup/zetup_config.py \
> -      --replace "'3.6']" "'3.6', '3.7']"
> +      --replace "'3.7']" "'3.7', '3.8']"

that would be https://github.com/zimmermanncode/zetup/blob/master/zetuprc#L11
