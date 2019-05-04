From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homesick: use bundlerApp
Date: Sat, 04 May 2019 13:10:25 +0000
Message-ID: <60508.rc280981237@nixpkgs.nixlore.dev>
In-Reply-To: <60508.patch.1e2527761639@nixpkgs.nixlore.dev>
References: <60508@nixpkgs.nixlore.dev> <60508.patch.1e2527761639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60508#discussion_r280981237
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/homesick/default.nix b/pkgs/tools/misc/homesick/default.nix
> @@ -1,13 +1,12 @@
> [...]
> -
> +{ lib, bundlerApp, git}:
> +bundlerApp {
> +  pname = "homesick";
>    gemdir = ./.;
> +  exes = [ "homesick" ];
>  
>    # Cannot use `wrapProgram` because the the help is aware of the file name.

Could we use `makeWrapper` with `--argv0` instead?
