From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix package sets based on integer-simple
Date: Fri, 13 Jul 2018 17:23:20 +0000
Message-ID: <43367.c404898783@nixpkgs.nixlore.dev>
In-Reply-To: <43367@nixpkgs.nixlore.dev>
References: <43367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43367#issuecomment-404898783
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @nh2 -- somewhat relevant for static linking, especially re:any issues encountered using libgmp (technical or due to licensing (?)).
> 
> Might make sense to have a GHC with dependencies containing static libraries (perhaps in addition to shared ones) to make it easier to statically link... things like gmp/zlib/ncurses (and libc if using glibc?).

@dtzWill That sounds pretty fantastic -- it feels like the right path forward is to first make building Haskell fully statically easy with nix in `master`, and then step by step ensure that all the native deps also play along nicely.
