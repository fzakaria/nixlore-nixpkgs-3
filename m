From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugis.gist-vim: depend on vimPlugins.WebAPI
Date: Thu, 12 Jul 2018 17:11:27 +0000
Message-ID: <43399.rc202111262@nixpkgs.nixlore.dev>
In-Reply-To: <43399.rc201997403@nixpkgs.nixlore.dev>
References: <43399@nixpkgs.nixlore.dev> <43399.rc201997403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43399#discussion_r202111262
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1863,7 +1863,7 @@ rec {
>        rev = "f0d63579eab7548cf12f979dc52ef5a370ecbe63";
>        sha256 = "06nix49j4inxy3rkcv32f4ka89g4crqwfqnrm3b76iwwky8m2p17";
>      };
> -    dependencies = [];
> +    dependencies = ["WebAPI"];

Thank you @Mic92 for the review. I filed a PR upstream, if @mattn is not willing to add it upstream, my other options would be to extend [nix#NixDerivation](https://github.com/NixOS/nixpkgs/blob/ee57cb3a2479d894ca407d32217bd4988482bf66/pkgs/misc/vim-plugins/vim2nix/autoload/nix.vim#L33-L123) to support a concept of `additional_dependencies`.
