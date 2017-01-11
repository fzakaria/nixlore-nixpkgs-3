From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR19: 19.1.6 -> 19.2
Date: Wed, 11 Jan 2017 04:48:30 +0000
Message-ID: <21775.rc95511713@nixpkgs.nixlore.dev>
In-Reply-To: <21775.rc95353320@nixpkgs.nixlore.dev>
References: <21775@nixpkgs.nixlore.dev> <21775.rc95353320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21775#discussion_r95511713
X-GitHub-Login: yurrriq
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

Your suggestion worked for me and I've included it in https://github.com/NixOS/nixpkgs/pull/21775/commits/5bb4d2b7320c05c1c1df5651084741d92b4d5053, @LnL7. I'd be happy to squash these two commits if y'all prefer.
