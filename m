From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Thu, 19 Mar 2020 20:54:51 +0000
Message-ID: <69130.rc395313999@nixpkgs.nixlore.dev>
In-Reply-To: <69130.patch.4234ef550c66@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev> <69130.patch.4234ef550c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#discussion_r395313999
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/vimacs.nix b/pkgs/applications/editors/vim/vimacs.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildInputs = [ vim (if useMacvim then macvim else vim_configurable) vimPlugins.vimacs ];
> +
> +  buildCommand = ''
> +    mkdir -p "$out"/bin
> +    cp "${vimPlugins.vimacs}"/share/vim-plugins/vimacs/bin/vim $out/bin/vimacs
> +    substituteInPlace "$out"/bin/vimacs \
> +      --replace '-vim}' '-@bin@/bin/vim}' \

Could this maybe be achieved by prepending to `PATH` with a wrapper instead? `substituteInPlace` is inherently brittle.
