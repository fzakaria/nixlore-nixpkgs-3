From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim plugins
Date: Mon, 12 Mar 2018 11:12:12 +0000
Message-ID: <36856.rc173761207@nixpkgs.nixlore.dev>
In-Reply-To: <36856.patch.f7ae3dbfa032@nixpkgs.nixlore.dev>
References: <36856@nixpkgs.nixlore.dev> <36856.patch.f7ae3dbfa032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36856#discussion_r173761207
X-GitHub-Login: Mic92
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

This change was not possible with `pkgs/misc/vim-plugins/vim2nix/additional-nix-code`?
