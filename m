From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 05:28:01 +0000
Message-ID: <28029.c370667933@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-370667933
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building `hello` to sanity check things, but that failed:

```
$ nix-build . -A hello
these derivations will be built:
  /nix/store/8a0cz8qzfg4v4l2yxmlk7icb4dvgxksr-stdenv.drv
  /nix/store/qlw07qppfjipzbwmfjdg67ymkpsyx0mk-hello-2.10.drv
building '/nix/store/8a0cz8qzfg4v4l2yxmlk7icb4dvgxksr-stdenv.drv'...
output '/nix/store/mhvcjf3rck7r907vn20dhis78kccngk5-stdenv' is not allowed to refer to the following paths:
    /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools
    /nix/store/lan2w3ab1mvpxj3ppiw2sizh8i7rpz7s-busybox
cannot build derivation '/nix/store/qlw07qppfjipzbwmfjdg67ymkpsyx0mk-hello-2.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qlw07qppfjipzbwmfjdg67ymkpsyx0mk-hello-2.10.drv' failed
```

I don't know why this is happening, though; I'd appreciate a helping hand.
