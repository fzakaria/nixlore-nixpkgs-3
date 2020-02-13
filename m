From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Thu, 13 Feb 2020 16:16:21 +0000
Message-ID: <75164.rc378964710@nixpkgs.nixlore.dev>
In-Reply-To: <75164.rc378835110@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev> <75164.rc378835110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#discussion_r378964710
X-GitHub-Login: teto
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

I've a better version of this locally (with luacheck in checkInputs as you mentioned) but failed to push because changes are mixed up with some changes necessary to compile neovim's master.
I will update this commit after 0.5 release I think. thanks.
