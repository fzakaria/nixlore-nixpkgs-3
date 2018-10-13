From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: warn on rev archives, resolves #32999
Date: Sat, 13 Oct 2018 18:18:38 +0000
Message-ID: <48325.rc224967857@nixpkgs.nixlore.dev>
In-Reply-To: <48325.rc224965332@nixpkgs.nixlore.dev>
References: <48325@nixpkgs.nixlore.dev> <48325.rc224965332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48325#discussion_r224967857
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

It isn't generic to /archive/* though, so we can't give that generic advice: not all URLs with `/archive/` will offer a .zip. The message right now is also too generic: I don't what a rev archive is without looking at the source code of where the error came from. Since we do only warn on specific cases, we should offer specific feedback.

I would make the error message:

> warning: Archives from GitHub revisions should use fetchFromGitHub.

and:

> warning: Archives from GitLab revisions should use fetchFromGitLab.

and print the appropriate error depending upon which one is being fetched from.
