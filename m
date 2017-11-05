From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Sun, 05 Nov 2017 12:16:04 +0000
Message-ID: <31263.c341968800@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-341968800
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah Yeah, we can definitely do the same thing with `LD_PRELOAD_PATH` and `NIX_LD_PRELOAD_PATH`. Just need to append `NIX_LD_PRELOAD_PATH` to `preloadlist` around line 1470 of `elf/rtld.c`.
