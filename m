From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add version with gc64 enabled
Date: Mon, 20 Jan 2020 14:21:47 +0000
Message-ID: <77800.c576295871@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-576295871
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe enabling `LJ_GC64` by default is to radical for now.

I suggest the following plan:
* update luajit_2_1 to latest `2.1` branch and build it with `-DLUAJIT_DISABLE_GC64` by default
* add flag in luajit_2_1 package E.g. `gc64` so packages like Minetest can use LJ_GC64 variant easily
* no need to have special variant luajit_2_1_gc64 (aarch64 is always LJ_GC64, so lualijt_2_1_gc64 and luajit_2_1 will be the same, it will confuse users, in future we maybe switch LJ_GC64 to default on all supported platforms)

@vcunat what do you think ?
