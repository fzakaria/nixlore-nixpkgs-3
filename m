From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: minor cleanups
Date: Wed, 18 Mar 2020 19:44:34 +0000
Message-ID: <82870.rc394597216@nixpkgs.nixlore.dev>
In-Reply-To: <82870.patch.b812a723f508@nixpkgs.nixlore.dev>
References: <82870@nixpkgs.nixlore.dev> <82870.patch.b812a723f508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82870#discussion_r394597216
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -91,11 +91,11 @@ let
> [...]
>            inherit (stdenv.hostPlatform) system;
>          };
> -    in with hsPkgs.elmPkgs; rec {
> +    in with hsPkgs.elmPkgs; {
>        elm-test = patchBinwrap [elmi-to-json] nodePkgs.elm-test;
>        elm-verify-examples = patchBinwrap [elmi-to-json] nodePkgs.elm-verify-examples;
>        elm-coverage =
> -        let patched = patchBinwrap [elm elmi-to-json] nodePkgs.elm-coverage;

this was not needed. npm installer doesn't use binwrap but it's own mechanism to download binary - this is already solved in `preBuild` hook.
