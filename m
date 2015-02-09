From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Mon, 09 Feb 2015 14:32:15 +0000
Message-ID: <6227.c73517372@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73517372
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a data point, I've had actual failures in my pure-Darwin work as a result of it using the global shell

> On Feb 9, 2015, at 06:08, Vladimír Čunát notifications@github.com wrote:
> 
> Having sh closure from the build machine seems a nontrivial impurity. Personally, I'd prefer to keep env instead in build-chroot-dirs (perhaps a statically-linked version to avoid the glibc problem) and use that to find (ba)sh on $PATH, typically provided by stdenv.
> 
> Of course, it's probably best to avoid any (/usr)/bin references when possible (stdenv.shell, patchShebangs).
> 
> —
> Reply to this email directly or view it on GitHub.
