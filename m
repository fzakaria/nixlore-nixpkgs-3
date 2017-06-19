From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nas: init at 1.9.4
Date: Mon, 19 Jun 2017 17:52:19 +0000
Message-ID: <26712.rc122777473@nixpkgs.nixlore.dev>
In-Reply-To: <26712.rc122733440@nixpkgs.nixlore.dev>
References: <26712@nixpkgs.nixlore.dev> <26712.rc122733440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26712#discussion_r122777473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nas/default.nix b/pkgs/servers/nas/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "17dk0ckm6mp1ajc0cd6bwyi638ynw2f6bhbn7gynrs0wfmiyldng";
> +  };
> +
> +  buildInputs = [ imake bison flex gccmakedep ]
> +  ++ (with xorg; [ xproto libXau libXt libXext libXaw libXpm ]);
> +
> +  buildPhase = ''
> +    xmkmf

I've found that `make WORLDOPTS="" World` is needed to ensure there are no build errors (default is `WORLDOPTS=-k` in Imakefile) and this only works for me using `buildPhase`
