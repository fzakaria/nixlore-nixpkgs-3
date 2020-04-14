From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon-bot: init at 2020-03-22
Date: Tue, 14 Apr 2020 08:31:41 +0000
Message-ID: <84906.rc407959302@nixpkgs.nixlore.dev>
In-Reply-To: <84906.rc407436932@nixpkgs.nixlore.dev>
References: <84906@nixpkgs.nixlore.dev> <84906.rc407436932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84906#discussion_r407959302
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

First did it manually to test it works - it does!

Converting this PR to a draft until mastodon-bot is published to npmjs.org so we can autogenerate most of the nixpkgs changes (https://github.com/yogthos/mastodon-bot/issues/39).

Thanks for the nudge!
