From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon-bot: init at 2020-03-22
Date: Mon, 13 Apr 2020 11:30:20 +0000
Message-ID: <84906.rc407436932@nixpkgs.nixlore.dev>
In-Reply-To: <84906.patch.6ccf751eec1f@nixpkgs.nixlore.dev>
References: <84906@nixpkgs.nixlore.dev> <84906.patch.6ccf751eec1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84906#discussion_r407436932
X-GitHub-Login: Mic92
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

Please move this to `pkgs/development/node-packages`.
In `default-v10.nix` you can see how to override packages.
