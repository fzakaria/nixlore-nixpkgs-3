From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.1.2 -> 7.4.0-exp1 (python 3)
Date: Mon, 25 Nov 2019 22:53:15 +0000
Message-ID: <74195.rc350464995@nixpkgs.nixlore.dev>
In-Reply-To: <74195.patch.7dd99adff854@nixpkgs.nixlore.dev>
References: <74195@nixpkgs.nixlore.dev> <74195.patch.7dd99adff854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74195#discussion_r350464995
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
> @@ -1,48 +1,50 @@
> [...]
>    };
>  
>    buildInputs = [
> -    pythonPackages.python
> -    pythonPackages.wrapPython
> +    python3Packages.python
> +    python3Packages.wrapPython
>      makeWrapper

`wrapPython` and `makeWrapper` should be `nativeBuildInputs` - not sure about imagemagick - where is that required?
