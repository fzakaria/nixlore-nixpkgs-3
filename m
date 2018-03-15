From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Thu, 15 Mar 2018 08:13:56 +0000
Message-ID: <31263.c373294811@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373294811
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou Ok!

@abbradar I implemented it, it works :) See https://github.com/oxij/nixpkgs/commits/glibc/ld-fallback

I decided to name the variable `LD_FALLBACK_PATH` because it's a generic thing.

The only issue I currently see is that `ldd` doesn't recognize the effect of `LD_FALLBACK_PATH` and reports `libGL.so` missing in my tests (everything else works, however). But maybe this should be considered a feature and not a bug (because those libraries are missing in some sense). Not yet sure.
