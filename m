From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/vimPlugins: add plugins + update
Date: Sun, 03 Nov 2019 22:44:13 +0000
Message-ID: <72241.rc341877449@nixpkgs.nixlore.dev>
In-Reply-To: <72241.rc341812976@nixpkgs.nixlore.dev>
References: <72241@nixpkgs.nixlore.dev> <72241.rc341812976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72241#discussion_r341877449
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

No I meant that if you want to go down that road, you'd have to adapt `update.py` to work with statements like `calendar-vim as mattn-calendar-vim` in `plugin-list`. That way no override would be necessary and auto updates would work.
