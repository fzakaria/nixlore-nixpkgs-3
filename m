From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Tue, 12 Feb 2019 11:26:51 +0000
Message-ID: <55635.rc255911474@nixpkgs.nixlore.dev>
In-Reply-To: <55635.patch.ff2ed1ad7919@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev> <55635.patch.ff2ed1ad7919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#discussion_r255911474
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -99,7 +74,7 @@ let
>          # Only display the log on error since it will contain a few normally
>          # irrelevant messages.
>          if ! $out/bin/nvim \
> -          -u ${vimUtils.vimrcFile (configure // { customRC = ""; })} \
> +          -u ${neovimrcFile} \

here I should erase the customRC
