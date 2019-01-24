From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Thu, 24 Jan 2019 09:31:33 +0000
Message-ID: <54460.rc250523892@nixpkgs.nixlore.dev>
In-Reply-To: <54460.patch.5aab7e6cf283@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev> <54460.patch.5aab7e6cf283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#discussion_r250523892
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

Won't this add paths without checking in `luaPathsSeen`?
