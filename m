From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwipe: init at 0.24
Date: Sun, 10 Jun 2018 20:11:48 +0000
Message-ID: <41664.rc194268970@nixpkgs.nixlore.dev>
In-Reply-To: <41664.patch.49252763b516@nixpkgs.nixlore.dev>
References: <41664@nixpkgs.nixlore.dev> <41664.patch.49252763b516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41664#discussion_r194268970
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwipe/default.nix b/pkgs/tools/security/nwipe/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  name = "nwipe-${version}";
> +  src = fetchFromGitHub {
> +    owner = "martijnvanbrummelen";
> +    repo = "nwipe";
> +    rev = "v${version}";
> +    sha256 = "0zminjngz98b4jl1ii6ssa7pkmf4xw6mmk8apxz3xr68cps12ls0";
> +  };
> +  nativeBuildInputs = [ automake autoconf ncurses parted pkgconfig ];

`parted` and `ncurses` should be `buildInputs`, not `nativeBuildInputs` (they don't need to run during the build).
