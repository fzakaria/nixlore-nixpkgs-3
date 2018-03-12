From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: Fix `destroy` terminating before it's done. Fixes #32545
Date: Mon, 12 Mar 2018 18:05:53 +0000
Message-ID: <32992.c372408059@nixpkgs.nixlore.dev>
In-Reply-To: <32992@nixpkgs.nixlore.dev>
References: <32992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32992#issuecomment-372408059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32992&attempt_id=5abeea54-41b2-48b8-97ec-3bfcf42fed61)

Attempted: tests.containers-imperative

Partial log (click to expand)
```
machine: exit status 1
machine: output:
error: command `nixos-container create foo --ensure-unique-name' did not succeed (exit code 1)
command `nixos-container create foo --ensure-unique-name' did not succeed (exit code 1)
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/ww1ca1y5xhmlqx6j3x8k3h3bacyg1pc5-vm-test-run-containers-imperative.drv' failed with exit code 255
[31;1merror:[0m build of '/nix/store/ww1ca1y5xhmlqx6j3x8k3h3bacyg1pc5-vm-test-run-containers-imperative.drv' failed
```
