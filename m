From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: add user agent
Date: Sat, 23 Dec 2017 22:23:11 +0000
Message-ID: <17757.rc158590220@nixpkgs.nixlore.dev>
In-Reply-To: <17757.patch.a26d9e3ba868@nixpkgs.nixlore.dev>
References: <17757@nixpkgs.nixlore.dev> <17757.patch.a26d9e3ba868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17757#discussion_r158590220
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -2,20 +2,23 @@ source $stdenv/setup
>  
>  source $mirrorsFile
>  
> +curlVersion=$(curl -V | head -1 | cut -d' ' -f2)

I'm doing this instead of `curl.version` to support native `stdenv` (e.g. on Darwin).
