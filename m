From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR19: 19.1.6 -> 19.2
Date: Tue, 10 Jan 2017 22:54:53 +0000
Message-ID: <21775.rc95476809@nixpkgs.nixlore.dev>
In-Reply-To: <21775.rc95353320@nixpkgs.nixlore.dev>
References: <21775@nixpkgs.nixlore.dev> <21775.rc95353320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21775#discussion_r95476809
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R19.nix b/pkgs/development/interpreters/erlang/R19.nix
> @@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      ./otp_build autoconf
> +  '' + optionalString stdenv.isDarwin ''
> +    substituteInPlace configure --replace "sw_vers" "/usr/bin/sw_vers"

We currently still use the `10.9` MacOS SDK so I would suggest using:
```
  prePatch = ''
    substituteInPlace configure.in \
      --replace '`sw_vers -productVersion`' '10.9'
  '';
```
