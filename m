From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable some imake builds on darwin
Date: Thu, 19 Apr 2018 21:54:30 +0000
Message-ID: <39173.rc182895780@nixpkgs.nixlore.dev>
In-Reply-To: <39173.rc182880496@nixpkgs.nixlore.dev>
References: <39173@nixpkgs.nixlore.dev> <39173.rc182880496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39173#discussion_r182895780
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xskat/default.nix b/pkgs/games/xskat/default.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation {
>    src = fetchurl {
>      inherit (s) url sha256;
>    };
> +  preBuild = ''
> +    substituteInPlace makefile --replace '/usr/bin/' "" \

When I put:
```
  preBuild = ''
    ls -rltah .
    exit 1
  '';
```
