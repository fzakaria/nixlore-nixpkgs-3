From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Fri, 22 Feb 2019 10:14:28 +0000
Message-ID: <56135.rc259282912@nixpkgs.nixlore.dev>
In-Reply-To: <56135.rc259257341@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.rc259257341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r259282912
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -3,23 +3,27 @@
> [...]
>  
> -  checkInputs = [ pytest psutil ];
> +  checkInputs = [ pytest psutil ] ++ stdenv.lib.optionals isPy3k [
> +    imageio-ffmpeg ffmpeg
> +  ];
>    propagatedBuildInputs = [ numpy pillow ] ++ stdenv.lib.optionals (!isPy3k) [
>      futures
>      enum34

@almarklein Thanks, that's exactly where I put them.
