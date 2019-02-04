From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Mon, 04 Feb 2019 10:06:54 +0000
Message-ID: <54978.rc253406180@nixpkgs.nixlore.dev>
In-Reply-To: <54978.rc253386972@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev> <54978.rc253386972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#discussion_r253406180
X-GitHub-Login: teto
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

Done
