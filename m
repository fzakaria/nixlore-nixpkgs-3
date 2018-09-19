From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 19 Sep 2018 02:30:27 +0000
Message-ID: <46864.c422627071@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422627071
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the logs I see this:

```
# github.com/hashicorp/terraform/vendor/github.com/bgentry/go-netrc/netrc
runtime: failed to create new OS thread (have 8 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
fatal error: newosproc
runtime stack:
runtime.throw(0x79b01d, 0x9)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/panic.go:608 +0x4c
runtime.newosproc(0x40004fa700)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/os_linux.go:166 +0x1ac
runtime.newm1(0x40004fa700)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/proc.go:1940 +0xe4
runtime.newm(0x7ba0c0, 0x0)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/proc.go:1919 +0x78
runtime.startTheWorldWithSema(0x1, 0x5f9c0)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/proc.go:1209 +0x1b0
runtime.gcMarkTermination.func3()
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/mgc.go:1644 +0x20
runtime.systemstack(0x0)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/asm_arm64.s:230 +0x90
runtime.mstart()
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/proc.go:1229
```

so I'm going to restart the build.

@GrahamcOfBorg build terraform_0_10-full terraform_0_11-full
