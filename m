From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 02:48:41 +0000
Message-ID: <84004.rc402022046@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402022046
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      url = "https://github.com/TaylanUB/${pname}/archive/v${version}.tar.gz";
> +      sha256 = "1j2jgc0sylxzsizngwlbsjpn663322w48spi1d3zx90akcl04lnb";
> +    };
> +    nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +    buildInputs = [ guile ];
> +  };
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

mkDerivation does this for you
```suggestion
```
