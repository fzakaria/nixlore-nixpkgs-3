From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bash-completions: init at 0.1
Date: Sat, 11 Nov 2017 15:10:34 +0000
Message-ID: <31518.rc150385568@nixpkgs.nixlore.dev>
In-Reply-To: <31518.patch.33ab98d684ae@nixpkgs.nixlore.dev>
References: <31518@nixpkgs.nixlore.dev> <31518.patch.33ab98d684ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31518#discussion_r150385568
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-bash-completions/default.nix b/pkgs/shells/nix-bash-completions/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "nix-bash-completions";
> +    rev = "v${version}";
> +    sha256 = "1gb6fmnask1xmjv5j5x0jb505lyp0p4lx2kbibfnb2gi57wapxaz";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/bash-completion/completions
> +    cp _* $out/share/bash-completion/completions

Nitpick: could be more precise, i.e. `cp _nix [...]`.
