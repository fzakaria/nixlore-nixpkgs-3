From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Sun, 30 Aug 2020 11:34:52 +0000
Message-ID: <83321.rc479758355@nixpkgs.nixlore.dev>
In-Reply-To: <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r479758355
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -22,29 +22,39 @@ let
> [...]
> +      for path in ${concatStringsSep " " paths}; do
>          if [ -d "$path/bin" ]; then
>            cd "$path/bin"
>            for prg in *; do
>              if [ -f "$prg" ]; then
>                rm -f "$out/bin/$prg"
>                if [ -x "$prg" ]; then
> -                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${if permitUserSite then "" else ''--set PYTHONNOUSERSITE "true"''} ${stdenv.lib.concatStringsSep " " makeWrapperArgs}

ah `--set NIX_PYTHONPREFIX "$out"` got lost, that explains
