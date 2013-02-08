From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per package CPU optimized CFLAGS
Date: Fri, 08 Feb 2013 08:41:25 +0000
Message-ID: <305.c13281439@nixpkgs.nixlore.dev>
In-Reply-To: <305@nixpkgs.nixlore.dev>
References: <305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305#issuecomment-13281439
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By making it per package, the price can be kept under control. My personal use case would be to compile an optimized webserver and database for example, not glibc or even the entire system. For heavily used processes, every extra percentage gained is pretty much a 'free' server upgrade.

However if you do end up recompiling half the system, it might be interesting to have every dependency also be optimized while you're at it. So when setting ffmpeg to optimized, have the packages depending on it be optimized as well.

Here are some (older) benchmarks comparing Gentoo optimized packages with Ubuntu 9: http://www.linux-mag.com/id/7715/2/
