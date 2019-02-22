From: "almarklein" <almarklein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Fri, 22 Feb 2019 08:58:50 +0000
Message-ID: <56135.rc259257846@nixpkgs.nixlore.dev>
In-Reply-To: <56135.patch.47519a1e4ef4@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.patch.47519a1e4ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r259257846
X-GitHub-Login: almarklein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -3,23 +3,27 @@
>  , fetchPypi
>  , pillow
>  , psutil
> +, imageio-ffmpeg
>  , pytest
>  , numpy
>  , isPy3k
> +, ffmpeg

Are you sure that ffmpeg (and imageio-ffmpeg) should be hard-dependencies here? They are optional dependencies from imageio's point of view, mainly because ffmpeg is quite heavy.
