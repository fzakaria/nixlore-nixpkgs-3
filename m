From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 12:13:16 +0000
Message-ID: <49409.rc237057722@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236848773@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236848773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r237057722
X-GitHub-Login: Ma27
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

that's even better! We don't want to pull check dependencies we don't need (yet) :+1:
