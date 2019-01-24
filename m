From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Thu, 24 Jan 2019 10:53:36 +0000
Message-ID: <54460.rc250555650@nixpkgs.nixlore.dev>
In-Reply-To: <54460.rc250523892@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev> <54460.rc250523892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#discussion_r250555650
X-GitHub-Login: teto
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

luaPathsSeen is effective when using the wrapper. The setup-hook is a bit different. With a naive version adding every possible folder for any package, it could end up too long. The version thus checks if the folder exists and only in that case it will add it to LUA_PATH. The "requiredLuaModules" calls `unique` function so it should prevent duplicates from appearing.
