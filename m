From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 01 Mar 2020 15:06:19 +0000
Message-ID: <80528.c593107358@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-593107358
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really @lovesegfault . If you'd like to merge it on your own branch it should make both `nvim-client` and `neovim` compile succesfully, but @teto and I still have an unresolved issue, see https://github.com/NixOS/nixpkgs/pull/80528#pullrequestreview-364539332

I'm not sure myself what would be the best way to go. Here's my summarize of the conclusions from the discussion:

1. Using cmake (`mkDerivation`) build for `luv` makes `lua.pkgs.nvim-client` fail to build because it doesn't detect `luv`.
2. Using `buildLuarocksPackage` _would_ make `nvim-client` detect `luv` and use it but then `luarocks make` is used instead of what `stdenv` does and then cmake is called by `luarocks` with different flags and it results in a configuration error, see https://github.com/NixOS/nixpkgs/pull/80528#pullrequestreview-364539332
3. Using `buildLuaPackage` or `toLuaModule` for the `mkDerivation` version of `luv`, builds `luv` and `neovim` OK but `nvim-client` still fails to detect `luv` if it was built that way.

If you ask me, Upstream does has some room for improvements with the way it handles `luarocks make`'s `cmake` call. ~~But in anycase, we need to fix (3) which is completely under our responsibility, and we'll be able to get away with upstream's lack of support for `luarocks make`. I tried exploring deeply our Lua build system and I couldn't figure out why do `toLuaModule` and `buildLuaPackage` don't work when they wrap `mkDerivation`.~~ EDIT: See https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-596111072
