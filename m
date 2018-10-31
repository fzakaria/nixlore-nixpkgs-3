From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: remove obsolete dependencies
Date: Wed, 31 Oct 2018 20:25:16 +0000
Message-ID: <49536.c434835127@nixpkgs.nixlore.dev>
In-Reply-To: <49536@nixpkgs.nixlore.dev>
References: <49536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49536#issuecomment-434835127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49536&attempt_id=b77fd828-a6b3-4fa2-82bd-1eed19060275)

Attempted: hugo

Partial log (click to expand)
```
runtime.systemstack_switch()
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/runtime/asm_arm64.s:178 +0x8 fp=0x40000f4790 sp=0x40000f4780 pc=0x5f918
runtime.main()
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/runtime/proc.go:130 +0x54 fp=0x40000f47d0 sp=0x40000f4790 pc=0x39464
runtime.goexit()
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/runtime/asm_arm64.s:1114 +0x4 fp=0x40000f47d0 sp=0x40000f47d0 pc=0x61f34
github.com/gohugoio/hugo/hugolib/paths
github.com/gohugoio/hugo/hugolib/filesystems
builder for '/nix/store/5lwmcr1y2801hq9f985hc5lis3xixvxa-hugo-0.50.drv' failed with exit code 56
error: build of '/nix/store/5lwmcr1y2801hq9f985hc5lis3xixvxa-hugo-0.50.drv' failed
```
