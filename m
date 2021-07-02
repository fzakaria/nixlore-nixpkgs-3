From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 02 Jul 2021 16:02:20 +0000
Message-ID: <43795.c873102570@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-873102570
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the `ghc865Binary` segfault to a musl point release upgrade: https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-873099795

I haven't found out _why_ the `1.2.1 -> 1.2.2` upgrade creates the segfault; the [release notes](https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v1.2.2#n2242) don't suggests anything.

Would appreciate anybody ot chime in who can help fix it!
