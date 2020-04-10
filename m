From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.create-elm-app: init at 4.2.4
Date: Fri, 10 Apr 2020 19:11:42 +0000
Message-ID: <84276.rc406901454@nixpkgs.nixlore.dev>
In-Reply-To: <84276.rc403964877@nixpkgs.nixlore.dev>
References: <84276@nixpkgs.nixlore.dev> <84276.rc403964877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84276#discussion_r406901454
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -106,6 +106,18 @@ let
> [...]
>            '';
>          };
> +
> +      create-elm-app = patchBinwrap [elm] (nodePkgs.create-elm-app.override {
> +        preRebuild = ''
> +          # This should not be needed (thanks to binwrap* being nooped) but for some reason it still needs to be done
> +          # in case of just this package
> +          sed 's/\"install\".*/\"install\":\"echo no-op\",/g' --in-place node_modules/elmi-to-json/package.json

@domenkozar i got it resolved. I would swear this wasn't working before but most likely I just did some stupid mistake - probably I was applying patch for `elm` instead of `elmi-to-json` or something.
