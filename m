From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Fri, 22 Feb 2019 10:31:16 +0000
Message-ID: <56135.rc259288560@nixpkgs.nixlore.dev>
In-Reply-To: <56135.rc259257846@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.rc259257846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r259288560
X-GitHub-Login: pmiddend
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

@almarklein I see your concern, but declaring it as a function parameter in the place you mention isn't really "depending" on it at runtime. It's just used as part of `checkInputs`, to execute the tests.
