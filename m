From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Fri, 22 Feb 2019 10:32:44 +0000
Message-ID: <56135.rc259289044@nixpkgs.nixlore.dev>
In-Reply-To: <56135.patch.47519a1e4ef4@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.patch.47519a1e4ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r259289044
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -1,28 +1,34 @@
> [...]
> +    sha256 = "1bdcrr5190jvk0msw2lswj4pbdhrcggjpj8m6q2a2mrxzjnmmrj2";
>      inherit pname version;
>    };
>  
> -  checkInputs = [ pytest psutil ];
> +  checkInputs = [ pytest psutil ] ++ stdenv.lib.optionals isPy3k [
> +    imageio-ffmpeg ffmpeg
> +    ] ++ stdenv.lib.optionals (!isPy3k) [ pathlib ];

@pmiddend `pathlib` is not an optional dependency and should thus be moved to `propagatedBuildInputs`.
