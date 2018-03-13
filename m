From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 16:46:26 +0000
Message-ID: <36903.c372735090@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372735090
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not to derail this issue but to me it seems like the limited sandbox shell that's used on 17.09 + nixStable2 is causing a fair amount of issues.

I think, the problem is that those packages are not pure and require `/bin/sh` to be not just POSIX shell. Maybe it'd be better to hunt down such packages and force them to explicitly use `bash` instead.

I'll try to hack together a PR for using bash in qmake through glibc and see how it goes.
