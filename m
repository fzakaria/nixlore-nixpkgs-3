From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alot: fix hardcoded Python in Zsh completion
Date: Fri, 11 Oct 2019 10:03:32 +0000
Message-ID: <70903.rc333918734@nixpkgs.nixlore.dev>
In-Reply-To: <70903.patch.8dc4c3953d3e@nixpkgs.nixlore.dev>
References: <70903@nixpkgs.nixlore.dev> <70903.patch.8dc4c3953d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70903#discussion_r333918734
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alot/default.nix b/pkgs/development/python-modules/alot/default.nix
> @@ -39,14 +39,18 @@ buildPythonPackage rec {
> [...]
>      cp -r docs/build/man $out/man
>    ''
>    + ''
>      mkdir -p $out/share/{applications,alot}
>      cp -r extra/themes $out/share/alot
>  
> +    substituteInPlace extra/completion/alot-completion.zsh \
> +      --replace "python3" "${completionPython}/bin/python"

`${completionPython.interpreter}`
