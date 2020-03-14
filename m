From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init maintainers/scripts/update-hackage
Date: Sat, 14 Mar 2020 14:28:13 +0000
Message-ID: <62105.rc392592387@nixpkgs.nixlore.dev>
In-Reply-To: <62105.rc381449600@nixpkgs.nixlore.dev>
References: <62105@nixpkgs.nixlore.dev> <62105.rc381449600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62105#discussion_r392592387
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-hackage b/maintainers/scripts/update-hackage
> @@ -0,0 +1,37 @@
> [...]
> +{
> +  local lc="$BASH_COMMAND" rc=$?
> +  test $rc -eq 0 || echo "*** error $rc: $lc"
> +}
> +
> +trap exit_trap EXIT
> +
> +HACKAGE_REPO="${1}"

thanks, I made some additionnal changes like adding a dedicated shell.nix
