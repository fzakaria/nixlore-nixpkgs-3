From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of linuxPackages.perf
Date: Thu, 18 Jan 2018 18:56:37 +0000
Message-ID: <34017.c358746271@nixpkgs.nixlore.dev>
In-Reply-To: <34017@nixpkgs.nixlore.dev>
References: <34017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34017#issuecomment-358746271
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to figure out why using the kernel `makeFlags` breaks the build. I tested the change on 4.14, but I don't think I tried 4.9 before.

I wanted to inherit the `makeFlags` from the kernel to avoid code duplication and because the kernel has some other make flags that I think are necessary for cross compiling (namely `HOSTCC` and `ARCH`), but I was not able to test cross builds because of failing dependencies.
