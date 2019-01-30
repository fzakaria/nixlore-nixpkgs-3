From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Wed, 30 Jan 2019 11:57:05 +0000
Message-ID: <54460.rc252225273@nixpkgs.nixlore.dev>
In-Reply-To: <54460.rc250523892@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev> <54460.rc250523892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#discussion_r252225273
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/setup-hook.sh b/pkgs/development/interpreters/lua-5/setup-hook.sh
> @@ -0,0 +1,72 @@
> [...]
> +    for pattern in @luacpathsearchpaths@;
> +    do
> +        addToLuaSearchPath LUA_CPATH "$PWD/$pattern"
> +    done
> +    cd -
> +}
> +
> +addEnvHooks "$hostOffset" startLuaEnvHook

Do you know if any duplication happens in case of multiple buildInputs propagate the same path?
