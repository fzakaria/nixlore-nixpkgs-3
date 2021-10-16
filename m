From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sat, 16 Oct 2021 16:37:56 +0000
Message-ID: <80528.rc730284891@nixpkgs.nixlore.dev>
In-Reply-To: <80528.patch.e397f80d9a99@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.patch.e397f80d9a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r730284891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -264,37 +264,38 @@ with super;
> [...]
> +      rm -rf deps
> +    ''
> +    # See the following issues:
> +    # - https://github.com/luarocks/luarocks/issues/1160
> +    # - https://github.com/luarocks/luarocks/issues/509
> +    # - https://github.com/luarocks/luarocks/issues/339
> +    + ''
> +      sed -i 's,\(option(WITH_SHARED_LIBUV.*\)OFF,\1ON,' CMakeLists.txt

```suggestion
      rm -r deps
      # See the following issues:
      # - https://github.com/luarocks/luarocks/issues/1160
      # - https://github.com/luarocks/luarocks/issues/509
      # - https://github.com/luarocks/luarocks/issues/339
      sed -i 's,\(option(WITH_SHARED_LIBUV.*\)OFF,\1ON,' CMakeLists.txt
```
