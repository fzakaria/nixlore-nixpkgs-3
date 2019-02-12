From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Tue, 12 Feb 2019 11:28:20 +0000
Message-ID: <55635.rc255911981@nixpkgs.nixlore.dev>
In-Reply-To: <55635.patch.ff2ed1ad7919@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev> <55635.patch.ff2ed1ad7919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#discussion_r255911981
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -113,7 +88,7 @@ let
>          # https://github.com/neovim/neovim/issues/9413
>          wrapProgram $out/bin/nvim \
>            --set NVIM_SYSTEM_RPLUGIN_MANIFEST $out/rplugin.vim \
> -          --add-flags "-u ${vimUtils.vimrcFile configure}"
> +          --add-flags "--cmd \"source ${neovimrcFile}\""

alternatively I can wrap with ` --set VIMINIT "source vimrc"` to recover the old behavior.
