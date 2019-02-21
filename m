From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Thu, 21 Feb 2019 12:57:00 +0000
Message-ID: <56135.rc258914762@nixpkgs.nixlore.dev>
In-Reply-To: <56135.rc258833462@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.rc258833462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r258914762
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -3,25 +3,28 @@
> [...]
>      inherit pname version;
>    };
>  
> -  checkInputs = [ pytest psutil ];
> +  checkInputs = [ pytest psutil imageio-ffmpeg ffmpeg ];
>    propagatedBuildInputs = [ numpy pillow ] ++ stdenv.lib.optionals (!isPy3k) [
>      futures
> +    imageio-ffmpeg

But you're adding it only when building for Python 2. You can conditionally add it to `checkInputs` but I'd completely leave it out of `propagatedBuildInputs` in that case.
