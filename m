From: "almarklein" <almarklein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Fri, 22 Feb 2019 08:57:10 +0000
Message-ID: <56135.rc259257341@nixpkgs.nixlore.dev>
In-Reply-To: <56135.patch.47519a1e4ef4@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.patch.47519a1e4ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r259257341
X-GitHub-Login: almarklein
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

I suspect this is where you could add `pathlib` (for https://github.com/imageio/imageio/issues/436)
