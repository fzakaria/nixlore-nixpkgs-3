From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quartus requires i686-linux to build on x86_64-linux
Date: Mon, 04 May 2020 22:40:56 +0000
Message-ID: <86506.c623745576@nixpkgs.nixlore.dev>
In-Reply-To: <86506@nixpkgs.nixlore.dev>
References: <86506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86506#issuecomment-623745576
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think these are avoidable, since ModelSim is a 32-bit executable. 

Yep, you're right, this is where the 32-bit dependencies come from. I was able to confirm that I _can't_ build freetype:

```
[travis@stgmachine:~/sources/nixpkgs]$ git rev-parse HEAD
ed755a6557052d7d74fe8cd7a308302dc56d84b3
[travis@stgmachine:~/sources/nixpkgs]$ cat /run/current-system/system
x86_64-linux
[travis@stgmachine:~/sources/nixpkgs]$ nix-build -E "with import ./default.nix {}; pkgsi686Linux.freetype" --check
error: a 'i686-linux' with features {} is required to build '/nix/store/fxwwkj7k10ljr32k8522vyvhlklfyq8a-freetype-2.10.1.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

This is _without_ `i686-linux` in `extra-platforms`; I can build freetype just fine if I put it back.
