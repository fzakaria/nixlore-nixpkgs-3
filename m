From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about lua ecosystem progress
Date: Sun, 16 Jun 2019 07:03:09 +0000
Message-ID: <56398.c502426997@nixpkgs.nixlore.dev>
In-Reply-To: <56398@nixpkgs.nixlore.dev>
References: <56398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56398#issuecomment-502426997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for Neovim, [you are correct](https://github.com/neovim/neovim/wiki/FAQ#why-lua-51-instead-of-lua-53) but as for AwesomeWM, [anything higher than 5.1 is fine](https://github.com/awesomeWM/awesome#build-dependencies). They both support LuaJIT as well.

I'm not sure what should be dictated as nixpkgs' policy but my opinion is that Lua 5.3 should be treated as the default as it's considered the latest version upstream. You are right that it has breaking changes and that's why Neovim Neovim explicitly requires 5.1 but this is an upstream issue, not nixpkgs'. 

Additionally, I think that in the specific case of Neovim, since LuaJIT is supported as well ~I would switch to it for this package specifically, it is certainly seems superior then Lua 5.1~, it's nice that it's build uses LuaJIT by default. but I think we should just rename the `luaPackages` name space to refer to `lua53Packages`. What do you think?

EDIT: The default Neovim build uses LuaJIT - it surprised me since it's inputs are `lua` and not `luajit`.
