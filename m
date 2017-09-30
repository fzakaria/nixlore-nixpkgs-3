From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaiconv: init at 7
Date: Sat, 30 Sep 2017 13:00:15 +0000
Message-ID: <29949.rc142005734@nixpkgs.nixlore.dev>
In-Reply-To: <29949.rc142004420@nixpkgs.nixlore.dev>
References: <29949@nixpkgs.nixlore.dev> <29949.rc142004420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29949#discussion_r142005734
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -215,6 +215,30 @@ let
> [...]
> +      description = "Lua bindings for POSIX iconv";
> +      maintainers = [ maintainers.richardipsum ];
> +    };
> +    preBuild = ''
> +      makeFlagsArray=(
> +        INSTALL_PATH="$out/lib/lua/${lua.luaversion}"
> +      );
> +    '';

Looking at my build log I don't think this is required, currently, I see:

    make[1]: Leaving directory '/tmp/nix-build-lua5.1-luaiconv-7.drv-0/lua-iconv-e8d34024a6b185a759733915f116cc5588550261-src'
    install -D -s iconv.so //nix/store/1khy7gdmz7fkim58ff05h7j2aflxb7hg-lua5.1-luaiconv-7/lib/lua/5.1/iconv.so
    post-installation fixup
    shrinking RPATHs of ELF executables and libraries in /nix/store/1khy7gdmz7fkim58ff05h7j2aflxb7hg-lua5.1-luaiconv-7
    shrinking /nix/store/1khy7gdmz7fkim58ff05h7j2aflxb7hg-lua5.1-luaiconv-7/lib/lua/5.1/iconv.so

and when I modify the contents of `INSTALL_PATH` by appending a test string `/TESTSTRING`, then I see:

    make[1]: Leaving directory '/tmp/nix-build-lua5.1-luaiconv-7.drv-0/lua-iconv-e8d34024a6b185a759733915f116cc5588550261-src'
    install -D -s iconv.so //nix/store/m9py1qwly24gf1mk5k7wqm3vdkq4dzab-lua5.1-luaiconv-7/lib/lua/5.1/TESTSTRING/iconv.so
    post-installation fixup
    shrinking RPATHs of ELF executables and libraries in /nix/store/m9py1qwly24gf1mk5k7wqm3vdkq4dzab-lua5.1-luaiconv-7
    shrinking /nix/store/m9py1qwly24gf1mk5k7wqm3vdkq4dzab-lua5.1-luaiconv-7/lib/lua/5.1/TESTSTRING/iconv.so

This gives me some confidence that `INSTALL_PATH` is being picked up, other lua packages also set their install dir this way, as I say I really have just adopted the existing conventions used in this file.
