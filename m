From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Mon, 25 Mar 2019 00:57:33 +0000
Message-ID: <52685.rc268464228@nixpkgs.nixlore.dev>
In-Reply-To: <52685.patch.15bb6289d990@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev> <52685.patch.15bb6289d990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#discussion_r268464228
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -291,7 +291,7 @@ let
>  
>          " tell vam about which plugins to load when:
>          let l = []
> -        ${lib.concatMapStrings (p: "call add(l, ${toNix p})\n") vam.pluginDictionaries}
> +        ${lib.concatMapStrings (p: "call add(l, {'name': '${p.pname}'})\n") plugins}

With the removal of that reference, `toNix` is not needed anymore.
