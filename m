From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: fix application
Date: Sat, 07 Dec 2019 20:21:48 +0000
Message-ID: <74364.rc355141741@nixpkgs.nixlore.dev>
In-Reply-To: <74364.rc355139932@nixpkgs.nixlore.dev>
References: <74364@nixpkgs.nixlore.dev> <74364.rc355139932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74364#discussion_r355141741
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
> @@ -11,27 +12,36 @@ python.pkgs.buildPythonApplication rec {
> [...]
> +
>    postInstall = ''
> -    mkdir -p $out/share
> -    mv $out/${python.sitePackages}/$out/share/locale $out/share
> -    rm -r $out/${python.sitePackages}/nix
> +     mkdir -p $out/share
> +     mv $out/${python.sitePackages}/$out/share/locale $out/share
> +     rm -r $out/${python.sitePackages}/nix

That was an accident, I was re-adding some stuff after experimenting. Thanks!
