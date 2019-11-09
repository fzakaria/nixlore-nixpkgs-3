From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sat, 09 Nov 2019 00:12:42 +0000
Message-ID: <73077.c552039228@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552039228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant to run strace on xdg-open with the `LD_PRELOAD` set. For example using:

```
env LD_PRELOAD=/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib/lib64/libgcc_s.so.1:/nix/store/b6fp8g085zyhq02vivdzdirb4mgp5ggi-openssl-1.1.1d/lib/libssl.so:/nix/store/5dn03xfw3wimm78nfpg67p1zj1025sbc-bzip2-1.0.6.0.1/lib/libbz2.so:/nix/store/gq60l1b9yv2b66m0d6g95anakr1bcbya-libredirect-0/lib/libredirect.so strace -f xdg-open https://nixos.org
```

Or maybe even tracing `kde-open5` directly.
