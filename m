From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr v52: build on Hydra
Date: Thu, 07 Nov 2019 17:26:55 +0000
Message-ID: <72969.c551181016@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969#issuecomment-551181016
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I've tried to run it in empty env - still segfault.
```
[danbst@station:~/dev/nixpkgs]$ env -i DISPLAY=:0 ./result/bin/firefox --no-remote
Segmentation fault (core dumped)

[danbst@station:~/dev/nixpkgs]$ nix-store -qR result | grep glibc
/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131
```
The working version has glibc 2.27, same as my system.

Anyway, I'll close the PR as I found two ways to achieve what I want without hacks. I may add a binary esr 52 attribute in a separate PR. Thanks, Michael!
