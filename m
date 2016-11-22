From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aptly: use wrapProgram instead of propagatedUserEnvPkgs
Date: Tue, 22 Nov 2016 14:26:24 +0000
Message-ID: <20622.rc89125193@nixpkgs.nixlore.dev>
In-Reply-To: <20622.rc89010979@nixpkgs.nixlore.dev>
References: <20622@nixpkgs.nixlore.dev> <20622.rc89010979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20622#discussion_r89125193
X-GitHub-Login: Mic92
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

Usually we prefer squashing commits for simple changes but the maintainer can do the same when merging.
