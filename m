From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Wed, 30 Jan 2019 12:47:27 +0000
Message-ID: <54460.rc252241083@nixpkgs.nixlore.dev>
In-Reply-To: <54460.rc252237891@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev> <54460.rc252237891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#discussion_r252241083
X-GitHub-Login: 7c6f434c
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

What I meant is that if `;$LUA_PATH` contains `;$topDir` we know that the bsae directory has been processed already.
