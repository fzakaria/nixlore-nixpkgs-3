From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/vimPlugins: add plugins + update
Date: Sat, 02 Nov 2019 14:23:55 +0000
Message-ID: <72241.rc341812976@nixpkgs.nixlore.dev>
In-Reply-To: <72241.patch.9ad55df9f365@nixpkgs.nixlore.dev>
References: <72241@nixpkgs.nixlore.dev> <72241.patch.9ad55df9f365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72241#discussion_r341812976
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -91,6 +91,18 @@ self: super: {
>      };
>    };
>  
> +  # do not auto-update this one, as the name clashes with calendar-vim

In that case we should have some way for the user to distinguish the two. Maybe it was a mistake to have the plugins in nixpkgs without namespaces.

Ideally you'd implement alias support in our plugin update infrastructure (`calendar-vim as mattn-calendar-vim` in `plugin-list`), but if you don't want to do that we should at least choose a more descriptive name.
