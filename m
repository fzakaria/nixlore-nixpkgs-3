From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadpixi-sam: init at 2016-09-15
Date: Sat, 17 Sep 2016 13:48:02 +0000
Message-ID: <18305.rc79284275@nixpkgs.nixlore.dev>
In-Reply-To: <18305.rc79280417@nixpkgs.nixlore.dev>
References: <18305@nixpkgs.nixlore.dev> <18305.rc79280417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18305#discussion_r79284275
X-GitHub-Login: RamKromberg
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

yup. will fix
