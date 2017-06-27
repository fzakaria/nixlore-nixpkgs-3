From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nas: init at 1.9.4
Date: Tue, 27 Jun 2017 19:19:55 +0000
Message-ID: <26712.rc124370683@nixpkgs.nixlore.dev>
In-Reply-To: <26712.patch.69aa5f5540d3@nixpkgs.nixlore.dev>
References: <26712@nixpkgs.nixlore.dev> <26712.patch.69aa5f5540d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26712#discussion_r124370683
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nas/default.nix b/pkgs/servers/nas/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${pname}-${version}.src.tar.gz";
> +    sha256 = "17dk0ckm6mp1ajc0cd6bwyi638ynw2f6bhbn7gynrs0wfmiyldng";
> +  };
> +
> +  nativeBuildInputs = [ imake bison flex_2_6_1 gccmakedep ];
> +
> +  buildInputs = with xorg; [ xproto libXau libXt libXext libXaw libXpm ];

`callPackage` is able to fill in parameters from the `xorg` attrset, so there's no need to pass the whole thing.
