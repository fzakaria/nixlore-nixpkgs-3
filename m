From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Basic Darwin->Darwin cross support
Date: Wed, 26 Apr 2017 00:50:03 +0000
Message-ID: <25047.c297206255@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047#issuecomment-297206255
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how do you test on Darwin? I've tried:

```
$ nix-build pkgs/top-level/release-cross.nix -A rpi.unzip
these derivations will be built:
  /nix/store/v8a9ibjxnwk275a5ly7a6fyv7ma3swdm-unzip-6.0-armv6l-unknown-linux-gnueabi.drv
building path(s) ‘/nix/store/vf1vjls11ss078wa27h8hkmpkm2z2b9n-unzip-6.0-armv6l-unknown-linux-gnueabi’
error: a ‘x86_64-linux’ is required to build ‘/nix/store/v8a9ibjxnwk275a5ly7a6fyv7ma3swdm-unzip-6.0-armv6l-unknown-linux-gnueabi.drv’, but I am a ‘x86_64-darwin’
```
