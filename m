From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init maintainers/scripts/update-hackage
Date: Wed, 19 Feb 2020 18:05:50 +0000
Message-ID: <62105.rc381449600@nixpkgs.nixlore.dev>
In-Reply-To: <62105.patch.571d83797bdd@nixpkgs.nixlore.dev>
References: <62105@nixpkgs.nixlore.dev> <62105.patch.571d83797bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62105#discussion_r381449600
X-GitHub-Login: rnhmjoj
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

```
./update-hackage: line 16: 1: unbound variable
*** error 1: HACKAGE_REPO="${1}"
```

This should go after the check for the number of args.
