From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.zetup: fix build
Date: Sat, 28 Mar 2020 13:40:27 +0000
Message-ID: <83570.rc399663773@nixpkgs.nixlore.dev>
In-Reply-To: <83570.rc399625652@nixpkgs.nixlore.dev>
References: <83570@nixpkgs.nixlore.dev> <83570.rc399625652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83570#discussion_r399663773
X-GitHub-Login: bhipple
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

I was actually staring at it for a while.  What's weird is the file I'm patching isn't the `zetuprc` (plain text), it's the `zetup/zetup_config.py`, which appears to be code-gen'd from the `zetuprc` (?) and doesn't exist in the repo.  I've sent a PR tho that I think will do it; we'll see what the maintainer says.
