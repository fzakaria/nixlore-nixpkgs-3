From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Mon, 04 Feb 2019 09:07:24 +0000
Message-ID: <54978.rc253386972@nixpkgs.nixlore.dev>
In-Reply-To: <54978.patch.0c0aae60cf30@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev> <54978.patch.0c0aae60cf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#discussion_r253386972
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -0,0 +1,117 @@
> [...]
> +PACKAGE=""
> +# we have to use a temp file else
> +TMP_FILE="$(mktemp)"
> +
> +exit_trap()
> +{
> +  local lc="$BASH_COMMAND" rc=$?
> +  test $rc -eq 0 || echo "*** error $rc: $lc"

Maybe also report `$TMP_FILE` for inspection/removal?

Aesthetically I would prefer reporting errors with `>&2`.
