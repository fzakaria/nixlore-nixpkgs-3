From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Sun, 03 Feb 2019 05:34:39 +0000
Message-ID: <54978.c460024831@nixpkgs.nixlore.dev>
In-Reply-To: <54978@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#issuecomment-460024831
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an update that I mark as RFC. I reintroduced the wrapLua mechanism etc. After looking at it, I couldn't see much to do to reduce code duplication. It's like python's wrapping infrastructure.

Building is a bit verbose because of 2 kinds o messages:
`Warning: The directory '' or its parent directory is not owned by the current user and the cache has been disabled. Please check the permissions and owner of that directory. If executing /nix/store/sgck3aj09nyhwni22bcp45cs62xnh84l-luarocks-2.4.4/bin/.luarocks-wrapped with sudo, you may want sudo's -H flag.`

and:
```
Missing dependencies for busted 2.0.rc13-0:
   lua_cliargs == 3.0-1 (not installed)
   luafilesystem >= 1.5.0 (not installed)
   luasystem >= 0.2.0-0 (not installed)
   dkjson >= 2.1.0 (not installed)
   say >= 1.3-0 (not installed)
   luassert >= 1.7.8-0 (not installed)
   lua-term >= 0.1-1 (not installed)
   penlight >= 1.3.2-2 (not installed)
   mediator_lua >= 1.1.1-0 (not installed)
```

I believe these 2 can be worked around but I already spent much time on the lua branch and the current branch *works* so I would rather fix those later (also it's easier to work on it once it's merged).

What I was thinking that could help reduce friction while merging is to remove from the generated packages list those that are already present in nixpkgs. It should prevent failures while letting us some time to finalize the infrastructure (aka update some packages to use lua environments, alias buildLuaRocks to buildLuaPackage and write the doc). @7c6f434c what do you think ? (**EDIT:** I removed duplicated packages)
