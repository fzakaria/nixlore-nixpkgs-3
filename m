From: "BananchickPasha" <BananchickPasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: added custom aliases
Date: Tue, 22 Jan 2019 20:04:13 +0000
Message-ID: <54476.rc249940093@nixpkgs.nixlore.dev>
In-Reply-To: <54476.rc249928341@nixpkgs.nixlore.dev>
References: <54476@nixpkgs.nixlore.dev> <54476.rc249928341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54476#discussion_r249940093
X-GitHub-Login: BananchickPasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -90,6 +91,8 @@ let
>          ln -s $out/bin/nvim $out/bin/vim
>        '' + optionalString viAlias ''
>          ln -s $out/bin/nvim $out/bin/vi
> +      '' + optionalString (customAlias != "") ''
> +        ln -s $out/bin/nvim $out/bin/${customAlias}

Thanks. I didn't know about this feature. Sorry of wasting your time on useless pull request.
