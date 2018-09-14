From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: warn if alias is used inside overrides
Date: Fri, 14 Sep 2018 13:57:43 +0000
Message-ID: <46638.rc217721919@nixpkgs.nixlore.dev>
In-Reply-To: <46638.rc217659932@nixpkgs.nixlore.dev>
References: <46638@nixpkgs.nixlore.dev> <46638.rc217659932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46638#discussion_r217721919
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -28,422 +18,16 @@ let
> [...]
> +};
>  
> -  fzfWrapper = buildVimPluginFrom2Nix {
> -    name = fzf.name;
> -    src = fzf.src;
> -    dependencies = [];
> -  };
> +toFix = lib.foldl' (lib.flip lib.extends) (self: generated) ([

Yes, I think so. Seems excessive in this case. Though the way it is we could easily add a feature allowing people to add their own vimPlugins overlays.
