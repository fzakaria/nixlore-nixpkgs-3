From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadpixi-sam: init at 2016-09-15
Date: Sat, 17 Sep 2016 09:37:22 +0000
Message-ID: <18305.rc79280417@nixpkgs.nixlore.dev>
In-Reply-To: <18305.patch.dd8335629da9@nixpkgs.nixlore.dev>
References: <18305@nixpkgs.nixlore.dev> <18305.patch.dd8335629da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18305#discussion_r79280417
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/deadpixi-sam/default.nix b/pkgs/applications/editors/deadpixi-sam/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace config.mk.def \
> +      --replace "/usr/include/freetype2" "${freetype.dev}/include/freetype2"
> +  '';
> +
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +  buildInputs = [ freetype.dev libX11 libXt libXft ];

I get the impression that `freetype.dev` is added here only because it is referenced in `postPatch`. If that is the case, you can safely remove it from build inputs.
