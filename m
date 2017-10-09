From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Mon, 09 Oct 2017 10:30:10 +0000
Message-ID: <29954.c335119682@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#issuecomment-335119682
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I think I finally understand what's happening, it seems as though setting `makeFlags` means the buildPhase will run `make`, but because there's no `Makefile` (for luacheck), the builder fails and exits. Whereas without this change, the buildPhase simply doesn't do anything because it doesn't find any `Makefile` and then the `installPhase` (for luacheck) runs:

```
$ nix-build -A luaPackages.luacheck
these derivations will be built:
  /nix/store/dykqjx1fnlppjpzqfdg0rw2lbwglsmig-lua5.2-luachecc-0.20.0.drv
building path(s) ‘/nix/store/f9sy0fikjpm2wfd3hxzmbqnhzxd6w65k-lua5.2-luachecc-0.20.0’
unpacking sources
unpacking source archive /nix/store/nxkk3wa4m8cqx6204jamcd1yh20agvwg-luacheck-0.20.0-src
source root is luacheck-0.20.0-src
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Installing luacheck 0.20.0 into /nix/store/f9sy0fikjpm2wfd3hxzmbqnhzxd6w65k-lua5.2-luachecc-0.20.0

    Detected POSIX environment
    Writing luacheck executable to bin/luacheck
        Running chmod +x "bin/luacheck" >/dev/null
    Installing luacheck modules into /nix/store/f9sy0fikjpm2wfd3hxzmbqnhzxd6w65k-lua5.2-luachecc-0.20.0/src
        Running mkdir -p "/nix/store/f9sy0fikjpm2wfd3hxzmbqnhzxd6w65k-lua5.2-luachecc-0.20.0/src/luacheck" >/dev/null
        Running cp "src/luacheck/main.lua" "/nix/store/f9sy0fikjpm2wfd3hxzmbqnhzxd6w65k-lua5.2-luachecc-0.20.0/src/luacheck" >/dev/null
        Running cp "src/luacheck/init.lua" "/nix/store/f9sy0fikjpm2wfd3hxzmbqnhzxd6w65k-lua5.2-luachecc-0.20.0/src/luacheck" >/dev/null
        Running cp "src/luacheck/config.lua" "/nix/store/f9sy0fikjpm2wfd3hxzmbqnhzxd6w65k-lua5.2-luachecc-0.20.0/src/luacheck" >/dev/null

etc etc...
```

(I renamed the name to `luachecc` temporarily to force it to build because otherwise it just shows the path to the previously built luacheck.)

So what should be done now..? :confused:
