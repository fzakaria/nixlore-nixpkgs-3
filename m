From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Tue, 05 Jun 2018 07:36:06 +0000
Message-ID: <40356.c394611672@nixpkgs.nixlore.dev>
In-Reply-To: <40356@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#issuecomment-394611672
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the bootstrap tarball on aarch64 currently comes without rust-docs installed.
This is a known upstream issue: https://github.com/rust-lang/rust/issues/49462
I will try to disable rust-docs for the meantime.

```
unpacking sources
unpacking source archive /nix/store/fs08qminsi7ipkcjgpvfrvi7g3s27q73-rust-1.26.0-aarch64-unknown-linux-gnu.tar.gz
source root is rust-1.26.0-aarch64-unknown-linux-gnu
setting SOURCE_DATE_EPOCH to timestamp 1525719903 of file rust-1.26.0-aarch64-unknown-linux-gnu/version
patching sources
patching script interpreter paths in .
./install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
./rustc/bin/rust-lldb: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
./rustc/bin/rust-gdb: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
install: error: unknown component: rust-docs
builder for '/nix/store/8xggc19aqp363scx8jrbq9hvy6gxm46d-rustc-bootstrap-1.26.0.drv' failed with exit code 1
cannot build derivation '/nix/store/zrccpaafc578109r1bxbplbssynq3384-cargo-1.26.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5y07wm6s1xlrzs978k5kgk6lxv1j84r0-rustc-1.26.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1nvs4asig6i16m9x892w14ig8gypq8kb-ripgrep-0.8.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1nvs4asig6i16m9x892w14ig8gypq8kb-ripgrep-0.8.1.drv' failed
```
