From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Fri, 05 Jun 2020 23:12:52 +0000
Message-ID: <75164.rc436202220@nixpkgs.nixlore.dev>
In-Reply-To: <75164.rc435984302@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev> <75164.rc435984302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#discussion_r436202220
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -16,7 +21,10 @@ let
>      ++ optionals doCheck [
>          nvim-client luv coxpcall busted luafilesystem penlight inspect
>        ]
> +    ++ optional devMode luacheck

luacheck is just for linting, it's not used during the functionaltest (it's deceptive :) )
