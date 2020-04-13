From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon-bot: init at 2020-03-22
Date: Mon, 13 Apr 2020 11:51:56 +0000
Message-ID: <84906.rc407443243@nixpkgs.nixlore.dev>
In-Reply-To: <84906.rc407436932@nixpkgs.nixlore.dev>
References: <84906@nixpkgs.nixlore.dev> <84906.rc407436932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84906#discussion_r407443243
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mastodon-bot/default.nix b/pkgs/applications/networking/mastodon-bot/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = old.buildInputs ++ [ pkgs.makeWrapper pkgs.lumo ];
> +  postInstall = ''
> +    # remove symlink to node_modules/.bin
> +    rm $out/bin
> +    mkdir $out/bin
> +
> +    # link to lumo executable
> +    patchShebangs $out/lib/node_modules/.bin/mastodon-bot

Thanks, having a look!
