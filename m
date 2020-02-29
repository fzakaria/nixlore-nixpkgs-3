From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: segfault in mksh
Date: Sat, 29 Feb 2020 19:38:38 +0000
Message-ID: <65876.c592986565@nixpkgs.nixlore.dev>
In-Reply-To: <65876@nixpkgs.nixlore.dev>
References: <65876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65876#issuecomment-592986565
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause of the problem: it is gcc's LTO, link-time optimisation.

Rebuilding mksh without the '-c lto' flag fixes the problem.

The author of mksh urges all package maintainers to build mksh without '-c lto' now. On the next release it will not allow building with lto.

Ref.: https://lists.debian.org/debian-devel/2019/07/msg00610.html
