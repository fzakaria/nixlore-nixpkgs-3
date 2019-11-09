From: "angordeyev" <angordeyev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sat, 09 Nov 2019 00:05:00 +0000
Message-ID: <73077.c552037836@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552037836
X-GitHub-Login: angordeyev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thank you, I am not sure about what log you want to obtain, here are some details:

The output of env int the system console does not contain LD_PRELOAD, it is only in Sublimetext.
```
'LD_PRELOAD': '/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib/lib64/libgcc_s.so.1:/nix/store/b6fp8g085zyhq02vivdzdirb4mgp5ggi-openssl-1.1.1d/lib/libssl.so:/nix/store/5dn03xfw3wimm78nfpg67p1zj1025sbc-bzip2-1.0.6.0.1/lib/libbz2.so:/nix/store/gq60l1b9yv2b66m0d6g95anakr1bcbya-libredirect-0/lib/libredirect.so'
```
xdg-open from the system console works correctly, it opens the default browser. I thought that the bug was in the xdg-open NixOS implementation first, but xdg-open itself works correctly which made me think the bug is in the package.

The output from calling 
strace -f xdg-open "https://nixos.org":
```
execve("/run/current-system/sw/bin/xdg-open", ["xdg-open", "https://nixos.org"], 0x7ffe188bdca0 /* 94 vars */) = 0
....
execve("/run/current-system/sw/bin/kde-open5", ["kde-open5", "https://nixos.org"], 0x2006008 /* 94 vars */) = 0 
```
