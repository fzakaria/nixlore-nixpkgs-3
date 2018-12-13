From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeStaticBinaries: add a static glibc when performing a mkDerivation
Date: Thu, 13 Dec 2018 22:12:10 +0000
Message-ID: <51966.c447139009@nixpkgs.nixlore.dev>
In-Reply-To: <51966@nixpkgs.nixlore.dev>
References: <51966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51966#issuecomment-447139009
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay- but it should be conditional on stdenv.hostPlatform.libc == glibc.

I had read that some things in glibc dont work when statically linked. Musl appears to have much better support.
