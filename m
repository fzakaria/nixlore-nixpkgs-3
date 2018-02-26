From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 16:41:47 +0000
Message-ID: <35543.c368565351@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368565351
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy

> in the special case of cc, we have a hack to make `buildPackages.stdenv.cc` do the right thing.

Elaborating on what I said above, this is actually *not* a hack. `stdenv` is a very weird because all the packages in it (except for `stdenv.libc`) are actually drawn from the *previous* stage. Pretending we only have `gcc`:

1. `stdenv.cc == buildPackages.cc`
2. `buildPackages.stdenv.cc == buildPackages.buildPackages.cc`
