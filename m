From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/lua: describe what lua and luaPackages refer to
Date: Tue, 15 Dec 2026 09:03:16 +0000
Message-ID: <601906.c7729420956@nixpkgs.nixlore.dev>
In-Reply-To: <601906@nixpkgs.nixlore.dev>
References: <601906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601906#issuecomment-7729420956
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for updating the doc. I had missed that lua / lua5 evaluate to lua5_5_compat (it's possible I merged the change without realizing :s ). 
I would rather follow upstream to avoid surprising users. Upstream disables compat by default so we should do the same. Also this makes us end up with:

> Because the interpreter builds differ, `lua.pkgs` and `luaPackages` are separate package sets.
> Hydra builds `lua55Packages` but not `lua5_5_compat.pkgs`, so libraries from `lua.pkgs` are usually built from source instead of downloaded from the binary cache.

Thanks for pointing this out. A user shouldn't have to see this much complexity in documentation (what is Hydra ?  lua55Packages ? it's confusing). I would rather have us  `lua.pkgs` = `luaPackages` = lua55Packages and mention `lua5_5_compat`.
