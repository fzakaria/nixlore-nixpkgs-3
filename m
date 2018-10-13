From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: warn on rev archives, resolves #32999
Date: Sat, 13 Oct 2018 16:55:12 +0000
Message-ID: <48325.rc224965332@nixpkgs.nixlore.dev>
In-Reply-To: <48325.patch.6fad2ae94bfb@nixpkgs.nixlore.dev>
References: <48325@nixpkgs.nixlore.dev> <48325.patch.6fad2ae94bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48325#discussion_r224965332
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -128,6 +127,11 @@ set -o noglob
>  
>  success=
>  for url in $urls; do
> +    if [[ -z "$postFetch" ]] &&
> +       [[ "$url" == https://github.com/*/archive/* ||
> +          "$url" == https://gitlab.com/*/-/archive/* ]]; then
> +        echo "warning: rev archives should use fetchzip instead"

Might be better to specifically say something in the message that this is for when using fetchurl to fetch an archive from github and gitlab.
