From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Wed, 30 Jan 2019 12:59:49 +0000
Message-ID: <54460.rc252245031@nixpkgs.nixlore.dev>
In-Reply-To: <54460.rc252237891@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev> <54460.rc252237891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#discussion_r252245031
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/setup-hook.sh b/pkgs/development/interpreters/lua-5/setup-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +    local pattern="$2"
> +    # delete longest match starting from
> +    local topDir="${pattern%%\?*}"
> +
> +    # export only if the folder exists else LUA_PATH grows too big
> +    if  [ ! -d "$topDir" ]; then return; fi
> +    # check for duplicate
> +    if [[ $LUA_PATH = *"$pattern"* ]]; then return; fi

ok I've dropped the check and renamed pattern to abs(olute)Pattern to make it easier it has a different meaning. No need to troll myself.
