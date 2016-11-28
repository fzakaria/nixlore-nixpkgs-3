From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: Use a patched QEMU for testing
Date: Mon, 28 Nov 2016 02:36:06 +0000
Message-ID: <20500.c263170533@nixpkgs.nixlore.dev>
In-Reply-To: <20500@nixpkgs.nixlore.dev>
References: <20500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20500#issuecomment-263170533
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Okay, this is very tricky to implement, because if we want to emulate the `stat` syscall, we need to use either `SIGSYS` or `ptrace` to intercept the call from seccomp. Unfortunately using `SIGSYS` we can't really do this properly, because we need to call the real `stat` syscall from within the signal handler which in turn is limited by seccomp.

This would lead to an infinite recursion, but usually the way to properly implement this with seccomp is to match only on specific arguments of `stat`, but we do have two pointers here which we can't dereference via the seccomp BPF program, so there is no way to avoid this recursion.

If we go for the second implementation, we could use a tracer to pause and re-inject the emulated syscall from outside the sandbox. But having a tracer attached to each process not only has an impact on performance but also can cause side-effects in terms of `ptrace`.

Both methods however have another big drawback: We'd lose cross-platform compatibility of `libseccomp`, because we need to alter the syscall's registers ourselves so it gets even more complicated: For example on `x86_64` we need to call stat based on the values of `RDI`, `RSI`, de-reference `RSI`, write the altered `struct stat` into it, write the new return code to `RAX` and also take care of `errno` (as in restoring it to the value just after `stat`).

On 32bit x86 we can just swap `R*` with `E*`, but on other platforms this is much more complicated (for example MIPS has indirect syscalls).

And on top of all that, we still have a build environment that's different than we have in older Nix, so we will see builds failing on newer Nix where they have succeeded in older Nix versions.

So all in all, I think this is not worth it, so it might be a good idea to either remove user namespaces altogether or make it the new standard for Nix builders (which also means, that we need to do patches like this very PR).

Speaking of builders, using user namespaces indeed **has** one particular advantage: We could implement a **real** `nix-shell --pure` which ends up in a real builder environment.
