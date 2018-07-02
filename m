From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports_shutil_get_terminal_size: 1.0 -> 2018-06-30
Date: Mon, 02 Jul 2018 15:08:54 +0000
Message-ID: <42840.rc199529462@nixpkgs.nixlore.dev>
In-Reply-To: <42840.rc199364781@nixpkgs.nixlore.dev>
References: <42840@nixpkgs.nixlore.dev> <42840.rc199364781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42840#discussion_r199529462
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
> @@ -104,13 +104,6 @@ stdenv.mkDerivation rec {
> [...]
>      ./patches/sphinx-1.7.patch
>  
> -    # https://trac.sagemath.org/ticket/25320
> -    (fetchpatch {
> -      name = "zero_division_error_formatting.patch";
> -      url = "https://git.sagemath.org/sage.git/patch/?h=f79070ddd09fa0ad6b340b097bd8d690a7aa35f0";
> -      sha256 = "02wsc3wbp8g8dk5jcjyv18d9v537h3zp5v8lwir46j4na4kj0dlb";
> -    })

It removes the sage patch that was applied to deal with an unpatched version of the backport.
