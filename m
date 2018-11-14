From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Chromium build optimizations
Date: Wed, 14 Nov 2018 06:59:35 +0000
Message-ID: <49797.c438558738@nixpkgs.nixlore.dev>
In-Reply-To: <49797@nixpkgs.nixlore.dev>
References: <49797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49797#issuecomment-438558738
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas  comment in source tells --
    How many symbols to include in the build. This affects the performance of
    the build since the symbols are large and dealing with them is slow.
    2 means regular build with symbols.
    1 means minimal symbols, usually enough for backtraces only. Symbols with
    internal linkage (static functions or those in anonymous namespaces) may not
    appear when using this level.
    0 means no symbols.
    -1 means auto-set according to debug/release and platform.

Actually setting was taken from arch build (and I aim more on build speedup, than executable size -- because 6-8 hours builds is annoying)
