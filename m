From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add version with gc64 enabled
Date: Mon, 20 Jan 2020 10:21:28 +0000
Message-ID: <77800.c576206318@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-576206318
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my experience enabling LJ_GC64 on beta3 release will cause random failures. Only way to have stable luajit with LJ_GC64 is to use recent 2.1 branch or some of the forks moonjit/OpenResty's luajit2) they have lot of stability patches for both aarch64 and LJ_GC64.

My suggestion is to update luajit_2_1 to latest commit in 2.1 branch (LJ_GC64 is [enabled by default](https://github.com/LuaJIT/LuaJIT/commit/bd00094c3b50e193fb32aad79b7ea8ea6b78ed25)). Then we can enable aarch64 builds and solve luajit memory problems (>2G on x86_64).
 
@vcunat I would love to have moonjit fork as a alternative interpreter available in the tree.
