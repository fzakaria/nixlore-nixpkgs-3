From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fast-syntax-highlighting:init at 1.54
Date: Mon, 18 Nov 2019 02:37:15 +0000
Message-ID: <65429.rc347183114@nixpkgs.nixlore.dev>
In-Reply-To: <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
References: <65429@nixpkgs.nixlore.dev> <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65429#discussion_r347183114
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix b/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  #adapted from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=zsh-fast-syntax-highlighting-git
> +  installPhase = ''
> +    _plugindir="$out/share/zsh/site-functions"
> +    _chromadir="$_plugindir/chroma"
> +    _themesdir="$_plugindir/themes"
> +
> +    cd "${src}"

Please don't use string interpolation, use the environment variable instead to allow users to override it.
```suggestion
    cd "$src"
```
Also this installPhase is a bit too complicated for its functionality (copy files from `"$src"` to `"$out"/share/zsh/site-functions`)...
