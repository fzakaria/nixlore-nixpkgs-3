From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/lua: describe what lua and luaPackages refer to
Date: Wed, 16 Dec 2026 02:44:06 +0000
Message-ID: <601906.c7757289981@nixpkgs.nixlore.dev>
In-Reply-To: <601906@nixpkgs.nixlore.dev>
References: <601906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601906#issuecomment-7757289981
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for updating the doc. I had missed that lua / lua5 evaluate to lua5_5_compat (it's possible I merged the change without realizing :s ). I would rather follow upstream to avoid surprising users. Upstream disables compat by default so we should do the same. Also this makes us end up with:
> 
> > Because the interpreter builds differ, `lua.pkgs` and `luaPackages` are separate package sets.
> > Hydra builds `lua55Packages` but not `lua5_5_compat.pkgs`, so libraries from `lua.pkgs` are usually built from source instead of downloaded from the binary cache.
> 
> Thanks for pointing this out. A user shouldn't have to see this much complexity in documentation (what is Hydra ? lua55Packages ? it's confusing). I would rather have us `lua.pkgs` = `luaPackages` = lua55Packages and mention `lua5_5_compat`.

@teto thanks for looking at this. The compat part was on purpose though. `lua` used to point at `lua5_2_compat`, and #569839 kept that with `lua5_5_compat`, so stuff people run through `lua` that nobody has migrated yet keeps the deprecated math functions like `math.pow`. `lua5_5` and `lua55Packages` are still upstream's default build. Only the convenience alias is on compat. The docs in that PR said `lua5_5`, so it was easy to miss, and that's why I opened this.

I agree that paragraph is a lot to put on users, and I'd rather fix the mismatch than document it. I think the cleanest way is having Hydra build the compat set and pointing `luaPackages` at it too, so `lua`, `lua5` and `luaPackages` all agree and come from the cache, while `lua5_5` and `lua55Packages` stay exactly upstream. That's roughly 155 more jobs per platform, on top of the six Lua sets Hydra already builds. If that sounds ok to you I can open it as a follow-up, and the docs here shrink to a couple of sentences.
