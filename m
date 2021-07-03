From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Sat, 03 Jul 2021 16:06:15 +0000
Message-ID: <43369.c873430006@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-873430006
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I suspect the approach of using both `musl` and `glibc` in the same binary as done by this PR (https://github.com/NixOS/nixpkgs/commit/4a1d311c4941839b0d1abf14df2c50cbc5434009) is breaking down now:

We now get segfaults with this approach: https://github.com/NixOS/nixpkgs/issues/118731

Why does/did this approach make sense? Isn't it generally disallowed to use the musl and glibc in the same binary, e.g. here:

* https://stackoverflow.com/questions/30151808/load-both-musl-libc-so-and-gcc-libc-so-in-the-same-process

Or should `ldd` on that ghc show only `glibc`, and `musl` is accidentally introduced somehow?
