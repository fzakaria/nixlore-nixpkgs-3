From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add version with gc64 enabled
Date: Mon, 20 Jan 2020 12:42:31 +0000
Message-ID: <77800.c576257583@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-576257583
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't used LuaJIT on aarch64, nothing I can add here except I saw loads of changes/fixes after 2.1-beta3 release. On x86_64 luajit 2.1-beta3 with LJ_GC64 is unusable, it event returns wrong values in the tables when mem usage goes over 2GB. I've experienced this on production setup and it was a big headache, I would like to spare others from this experience :)

It is a bummer that Mike (LuaJIT author) did latest release in 2017, I would very much like recent LuaJIT 2.1 tagged and released in any way. But reality (at least mine :) ) is that there was recent activity on 2.1 branch which pulled all the relevant fixes and using it by default in luajit_2_1 should be safe option, only exception is problem with light userdata in LJ_GC64 mode which @vcunat mentioned, but I would still go with LJ_GC64 enabled and fix packages which have problems with light userdata.

I hope fork situation will crystallize soon.
