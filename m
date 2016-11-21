From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aptly: use wrapProgram instead of propagatedUserEnvPkgs
Date: Mon, 21 Nov 2016 23:35:14 +0000
Message-ID: <20622.rc89014008@nixpkgs.nixlore.dev>
In-Reply-To: <20622.rc89010979@nixpkgs.nixlore.dev>
References: <20622@nixpkgs.nixlore.dev> <20622.rc89010979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20622#discussion_r89014008
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aptly/default.nix b/pkgs/tools/misc/aptly/default.nix
> @@ -15,12 +15,17 @@ buildGoPackage rec {
> [...]
>    goDeps = ./deps.nix;
>  
> +  buildInputs = [ makeWrapper ];
> +
>    postInstall = ''
>      rm $bin/bin/man
> +    wrapProgram "$bin/bin/aptly" \
> +      --prefix PATH ":" "${gnupg1compat}/bin" \

Nice! Should I cancel my pull request and make a new one or can I update this one?
