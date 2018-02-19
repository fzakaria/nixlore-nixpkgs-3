From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: bump for minor fix to unbreak seccomp builds
Date: Mon, 19 Feb 2018 20:20:25 +0000
Message-ID: <35193.c366794051@nixpkgs.nixlore.dev>
In-Reply-To: <35193@nixpkgs.nixlore.dev>
References: <35193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35193#issuecomment-366794051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35193&attempt_id=037b4af3-7e92-4a30-a222-b7fda3097a09)

Partial log (click to expand)
```
    chmod: changing permissions of '/private/tmp/nix-test/store/vsp6si7iihwzd3imh656a8w0dbg5zl9z-nondeterministic.drv': Operation not permitted
running test tests/plugins.sh... [FAIL]
    + set -o pipefail
    ++ nix eval '(builtins.anotherNull)' --option setting-set true --option plugin-files /private/tmp/nix-build-nix-2.0pre5968_a6c0b773.drv-0/source/tests/plugins/libplugintest.dylib
    error: opening lock file '/private/tmp/nix-test/var/nix/db/big-lock': Permission denied
    + res=
47 out of 50 tests failed
make: *** [mk/tests.mk:12: installcheck] Error 1
builder for '/nix/store/k14hxlzbf7q869wzx5axpgv6byn60fsp-nix-2.0pre5968_a6c0b773.drv' failed with exit code 2
error: build of '/nix/store/k14hxlzbf7q869wzx5axpgv6byn60fsp-nix-2.0pre5968_a6c0b773.drv' failed
```
