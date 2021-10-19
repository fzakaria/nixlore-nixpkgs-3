From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf-tools execsnoop does not work with 4.19 kernels
Date: Tue, 19 Oct 2021 03:48:03 +0000
Message-ID: <52752.c946343494@nixpkgs.nixlore.dev>
In-Reply-To: <52752@nixpkgs.nixlore.dev>
References: <52752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52752#issuecomment-946343494
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easily reproducible. [This comment](https://unix.stackexchange.com/a/345021/497521) suggests that it will keep happening indefinitely. To reproduce, compare the output of `execsnoop` from `perf-tools` vs. from `linuxPackages.bcc`.

I think that we should move `perf-tools` to under `linuxPackages` since it clearly depends on kernel-version-specific behavior, but also we should not install `execsnoop` as-is if it is just going to be broken. Do we have a policy that would let us replace that one executable with a stub explaining that they installed the wrong package?
