From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aptly: use wrapProgram instead of propagatedUserEnvPkgs
Date: Mon, 21 Nov 2016 23:12:28 +0000
Message-ID: <20622.rc89010979@nixpkgs.nixlore.dev>
In-Reply-To: <20622.patch.3797327ce75d@nixpkgs.nixlore.dev>
References: <20622@nixpkgs.nixlore.dev> <20622.patch.3797327ce75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20622#discussion_r89010979
X-GitHub-Login: joachifm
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

Can be simplified by `makeBinPath [ foo bar ]`
