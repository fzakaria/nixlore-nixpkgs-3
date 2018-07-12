From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugis.gist-vim: depend on vimPlugins.WebAPI
Date: Thu, 12 Jul 2018 11:14:09 +0000
Message-ID: <43399.rc201997403@nixpkgs.nixlore.dev>
In-Reply-To: <43399.patch.0db2c257531d@nixpkgs.nixlore.dev>
References: <43399@nixpkgs.nixlore.dev> <43399.patch.0db2c257531d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43399#discussion_r201997403
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1863,7 +1863,7 @@ rec {
>        rev = "f0d63579eab7548cf12f979dc52ef5a370ecbe63";
>        sha256 = "06nix49j4inxy3rkcv32f4ka89g4crqwfqnrm3b76iwwky8m2p17";
>      };
> -    dependencies = [];
> +    dependencies = ["WebAPI"];

This will get overwritten unless persisted in `nixpkgs/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/`. Also I am not sure how this would work for the `dependencies` field that is usually interfered by `vim2nix`. If there is no easy way to do this it is better to remove this plugin from `nixpkgs/pkgs/misc/vim-plugins/vim-plugin-names` and move it up in the file so it will not be automatically updated.
