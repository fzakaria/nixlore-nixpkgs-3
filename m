From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Thu, 24 Jan 2019 13:22:15 +0000
Message-ID: <54460.rc250602144@nixpkgs.nixlore.dev>
In-Reply-To: <54460.rc250523892@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev> <54460.rc250523892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#discussion_r250602144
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

Are these called for  `requiredLuaModules` or for `buildInputs`, though?

(Also, is there a reasonable way to just use wrappers during normal builds, to reduce code duplication, as well as confusion because of inexact duplication?)

(also, if `luaPathsSeen` is not relevant for this file, why the comment mentions it?)
