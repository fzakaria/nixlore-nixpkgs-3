From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Thu, 13 Feb 2020 12:40:10 +0000
Message-ID: <75164.rc378835110@nixpkgs.nixlore.dev>
In-Reply-To: <75164.patch.c1b8f44944fb@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev> <75164.patch.c1b8f44944fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#discussion_r378835110
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -15,9 +16,11 @@ let
>    neovimLuaEnv = lua.withPackages(ps:
>      (with ps; [ lpeg luabitop mpack ]
>      ++ optionals doCheck [
> -        nvim-client luv coxpcall busted luafilesystem penlight inspect
> +        nvim-client luv coxpcall busted luafilesystem penlight inspect luacheck

I don't like this unneeded package added to the environment. `neovimLuaEnv` is in `buildInputs` - meaning they all fill up the closure. It would have been awesome if it could have been put into `nativeBuildInputs` or `checkInputs` somehow, along with `busted`, `penlight` and `inspect` as well.
