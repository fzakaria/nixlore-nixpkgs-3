From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Fri, 20 Mar 2020 11:54:00 +0000
Message-ID: <69130.rc395587886@nixpkgs.nixlore.dev>
In-Reply-To: <69130.rc395316403@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev> <69130.rc395316403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#discussion_r395587886
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -475,6 +475,20 @@ self: super: {
> [...]
>      });
>  
> +  vimacs = super.vimacs.overrideAttrs(old: {
> +    buildPhase = ''
> +      substituteInPlace bin/vim \
> +        --replace '/usr/bin/vim' 'vim' \
> +        --replace '/usr/bin/gvim' 'gvim'
> +      rm -r plugin/vimacs

Please also add that explanation as an inline comment. Everything that is non-obvious should be commented inline, the next person editing the derivation might not know that.
