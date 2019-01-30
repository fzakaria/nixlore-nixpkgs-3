From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Wed, 30 Jan 2019 12:21:48 +0000
Message-ID: <54460.rc252232594@nixpkgs.nixlore.dev>
In-Reply-To: <54460.rc250523892@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev> <54460.rc250523892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#discussion_r252232594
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

I've added a check against duplicates but this hook is run when building user environments so IIRC it is run only on the environment folder.
