From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 19 Sep 2018 17:16:11 +0000
Message-ID: <46864.c422885355@nixpkgs.nixlore.dev>
In-Reply-To: <46864@nixpkgs.nixlore.dev>
References: <46864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46864#issuecomment-422885355
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seeing the same error again on aarch64-linux. It's a coin toss with this error. I believe the PR is ready to merge regardless.

```
# github.com/terraform-providers/terraform-provider-spotinst/vendor/github.com/jmespath/go-jmespath
runtime: failed to create new OS thread (have 2 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
fatal error: newosproc
runtime stack:
runtime.throw(0x79b01d, 0x9)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/panic.go:608 +0x4c
runtime.newosproc(0x4000126000)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/os_linux.go:166 +0x1ac
runtime.newm1(0x4000126000)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/proc.go:1940 +0xe4
runtime.newm(0x7ba198, 0x0)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/proc.go:1919 +0x78
runtime.main.func1()
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/proc.go:131 +0x28
runtime.systemstack(0x5f82c)
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/asm_arm64.s:230 +0x90
runtime.mstart()
        /nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11/share/go/src/runtime/proc.go:1229
```
