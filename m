From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc{822,863}Binary: fix to work w/musl again, __strdup -> strdup
Date: Mon, 18 Mar 2019 00:38:42 +0000
Message-ID: <57784.c473732659@nixpkgs.nixlore.dev>
In-Reply-To: <57784@nixpkgs.nixlore.dev>
References: <57784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57784#issuecomment-473732659
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Non-blocking question: this seems to be the host runtime system, which will be linked into stage1. Can't stage1 use glibc and emit a musl stage2?

I don't know enough about ghc's compilation infrastructure to say, but that seems reasonable.
Since most of what we use this for is to build the other compilers, is that different than handling across stages?
