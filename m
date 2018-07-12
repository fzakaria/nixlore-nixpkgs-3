From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugis.gist-vim: depend on vimPlugins.WebAPI
Date: Thu, 12 Jul 2018 11:16:54 +0000
Message-ID: <43399.rc201998113@nixpkgs.nixlore.dev>
In-Reply-To: <43399.rc201997403@nixpkgs.nixlore.dev>
References: <43399@nixpkgs.nixlore.dev> <43399.rc201997403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43399#discussion_r201998113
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

Dependencies are usually found by a file like this in the plugin repository: https://github.com/MarcWeber/vim-addon-manager/blob/master/addon-info.json 
You could make a pull request for `gist-vim` to add this file. Otherwise you can stick to the alternative I described before.
