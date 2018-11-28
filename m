From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 07:27:03 +0000
Message-ID: <49409.rc236965326@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236848773@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236848773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236965326
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairosvg/1_x.nix b/pkgs/development/python-modules/cairosvg/1_x.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  checkInputs = [ nose fontconfig cssselect2 defusedxml pillow tinycss2 ];
> +
> +  # Almost all tests just fail. Not sure how to fix them.
> +  doCheck = false;
> +
> +  checkPhase = ''
> +    FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf nosetests .

Ok, thanks! I just left it there in case someone wants to try to enable them in the future so there'd be some starting point with `checkPhase` and `checkInputs` as they were non-trivial. I commented them out now.
