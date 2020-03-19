From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Thu, 19 Mar 2020 20:59:23 +0000
Message-ID: <69130.rc395316298@nixpkgs.nixlore.dev>
In-Reply-To: <69130.patch.4234ef550c66@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev> <69130.patch.4234ef550c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#discussion_r395316298
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -475,6 +475,20 @@ self: super: {
>        };
>      });
>  
> +  vimacs = super.vimacs.overrideAttrs(old: {
> +    buildPhase = ''
> +      substituteInPlace bin/vim \
> +        --replace '/usr/bin/vim' 'vim' \

Upstream should probably not hardcode those paths. Could you open an issue on their issue tracker and link it here?
