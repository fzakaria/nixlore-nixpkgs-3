From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim plugins
Date: Mon, 12 Mar 2018 11:18:23 +0000
Message-ID: <36856.rc173762689@nixpkgs.nixlore.dev>
In-Reply-To: <36856.rc173761207@nixpkgs.nixlore.dev>
References: <36856@nixpkgs.nixlore.dev> <36856.rc173761207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36856#discussion_r173762689
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -148,6 +148,31 @@ rec {
> [...]
> +
> +    dependencies = [];
> +    propogatedBuildInputs = [ LanguageClient-neovim-bin ];
> +
> +    preFixup = ''
> +      substituteInPlace "$out"/share/vim-plugins/LanguageClient-neovim/plugin/LanguageClient.vim \
> +        --replace "let l:command = [s:root . '/bin/languageclient']" "let l:command = ['${LanguageClient-neovim-bin}/bin/languageclient']"
> +    '';

@Mic92: @johnchildren tried to do it, but failed ([here](https://github.com/NixOS/nixpkgs/issues/33391#issuecomment-372066712)). But I'm sure any suggestion how to do it would be great.
