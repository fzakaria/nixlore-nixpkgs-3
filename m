From: "shreyanshk" <shreyanshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix icon not displaying
Date: Wed, 16 Oct 2019 20:27:12 +0000
Message-ID: <70353.rc335692071@nixpkgs.nixlore.dev>
In-Reply-To: <70353.rc331334675@nixpkgs.nixlore.dev>
References: <70353@nixpkgs.nixlore.dev> <70353.rc331334675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70353#discussion_r335692071
X-GitHub-Login: shreyanshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -80,6 +80,10 @@ let
>          substitute ${neovim}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
>            --replace 'TryExec=nvim' "TryExec=$out/bin/nvim" \
>            --replace 'Name=Neovim' 'Name=WrappedNeovim'
> +
> +				# add icon to display
> +				mkdir -p $out/share/pixmaps

@teto ,
Changes added. Please review.

For some reason unbeknownst to me, 15 (!) people were added as reviewers to this PR. I'm terribly sorry the annoyance but I'm not sure how to correct it.
