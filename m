From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: add user agent
Date: Mon, 11 Jun 2018 01:59:12 +0000
Message-ID: <17757.rc194279838@nixpkgs.nixlore.dev>
In-Reply-To: <17757.rc192219750@nixpkgs.nixlore.dev>
References: <17757@nixpkgs.nixlore.dev> <17757.rc192219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17757#discussion_r194279838
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -2,20 +2,23 @@ source $stdenv/setup
> [...]
>  
>  # Curl flags to handle redirects, not use EPSV, handle cookies for
>  # servers to need them during redirects, and work on SSL without a
>  # certificate (this isn't a security problem because we check the
>  # cryptographic hash of the output anyway).
> -curl="curl \
> - --location --max-redirs 20 \
> - --retry 3 \

Good catch, thanks!
