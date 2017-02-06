From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Mon, 06 Feb 2017 15:54:53 +0000
Message-ID: <22285.rc99615807@nixpkgs.nixlore.dev>
In-Reply-To: <22285.rc99612400@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.rc99612400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99615807
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/electricsheep/default.nix b/pkgs/misc/screensavers/electricsheep/default.nix
> @@ -1,22 +1,51 @@
> [...]
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://github.com/scottdraves/${pname}.git";
> +    sha256 = "1zcn6q0dl0ip85b8b4kisc5lqjb1cs0hpzlx4l5995l6mhq9kxis";
>    };
>  
> -  buildInputs = [pkgconfig expat zlib libpng libjpeg xorg.xlibsWrapper xorg.libXv];
> +  #nativeBuildInputs = [ autoreconfHook ];

currently, i am running `./autogen.sh` in `configurePhase` manually, as `autoreconfHook` is giving me the following error:

`./configure: line 18537: syntax error near unexpected token PTHREAD_OK=true,PTHREAD_OK=false'`
`./configure: line 18537:ACX_PTHREAD(PTHREAD_OK=true,PTHREAD_OK=false)'`

im not sure about this error, or if im missing something when invoking `autoreconfHook` ?

It works correctly as is manually, without invoking `autoreconfHook`.  i left it commented to show this, as hopefully there is an obvious fix?
