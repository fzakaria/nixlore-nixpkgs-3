From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Mon, 23 Mar 2020 20:56:47 +0000
Message-ID: <83119.rc396751381@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396706866@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396706866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r396751381
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -407,6 +462,12 @@ def parse_args():
>          default=DEFAULT_OUT,
>          help="Filename to save generated nix code",
>      )
> +    parser.add_argument(

I don't know exactly what the use case for the `--input-file` argument of this script is so I was cautious. It seems designed so one could maintain their own plugin list and it would be unexpected for this script to magically rewrite their file.
