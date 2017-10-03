From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Tue, 03 Oct 2017 06:01:58 +0000
Message-ID: <29957.c333747914@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-333747914
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following is needed:
1. a method for finding packages/dependencies during a build, with `nix-build` and `nix-shell`
2. a method for finding packages/dependencies after a build
3. a method for using packages/dependencies with `nix-shell -p`

For 1) typically a `setupHook` is used. This one is also used by 3) if the derivation with the `setupHook` is propagated by the package added with `nix-shell -p`.

I think its better to create a `LUA_PATH` in Nix by adding a certain attribute/identifier to Lua packages, and to have a `luaWithPackages` function, like we have with Python (where it doesn't use a `setupHook` and Haskell. This `luaWithPackages` you can use with `nix-shell`, i.e. `nix-shell -p 'luaWithPackages(ps: with ps; [ pkg1 pkg2 ])'`
