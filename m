From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Thu, 21 Feb 2019 10:08:39 +0000
Message-ID: <56135.rc258859138@nixpkgs.nixlore.dev>
In-Reply-To: <56135.rc258833462@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.rc258833462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r258859138
X-GitHub-Login: pmiddend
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

This is a bit difficult: `imageio-ffmpeg` only works on Python 3. `imageio` works (without ffmpeg) with 2 and 3. But I cannot disable the ffmpeg tests easily (nor do I really want to). I could disable _all_ tests for Python 2, but that's bad, too.
