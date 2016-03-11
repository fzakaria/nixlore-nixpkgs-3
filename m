From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: Update, add Mac support, drop old versions.
Date: Fri, 11 Mar 2016 19:06:29 +0000
Message-ID: <10976.c195501369@nixpkgs.nixlore.dev>
In-Reply-To: <10976@nixpkgs.nixlore.dev>
References: <10976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10976#issuecomment-195501369
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
I'm no longer interested in maintaining this because I maintain my own Nix expressions for a from-source toolchain - [link](https://github.com/ambrop72/aprinter/blob/master/nix/gcc-arm-embedded-fromsrc.nix).

Anyway the issue I mentioned has been [discussed](https://sourceware.org/ml/newlib/2016/threads.html#00000) on the newlib mailing list and it would not be fixed. In summary, there has been an upstream change in newlib related to the printf formats which breaks `PRI*8` formats when newlib is
configured either with `--enable-newlib-nano-formatted-io` or without
`--enable-newlib-io-c99-format` (the former being the case here). On my own toolchain I build with the latter only to avoid the issue.
