From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Mon, 27 Jan 2020 17:16:18 +0000
Message-ID: <67243.c578854068@nixpkgs.nixlore.dev>
In-Reply-To: <67243@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#issuecomment-578854068
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed up the git history myself a bit, also marked `aarch64` as broken since ofborg failed for it. Also added the test to `all-tests.nix`. But it seems that the test is in fact broken, running it yields:
```
(0.04 seconds)
machine: must succeed: redis-cli -p 8102 ping
machine# [    6.375255] dynomite[669]: [2020-01-27 17:15:22.236] client_unref_internal_try_put:95 <CONN_CLIENT 0x10598d0 -1 from '127.0.0.1:50376'> unref owner <POOL 0x10474d0 'dyn_o_mite'>
machine: exit status 0
(0.02 seconds)
error: Died at (eval 19) line 4, <__ANONIO__> line 671.
(7.14 seconds)
Died at (eval 19) line 4, <__ANONIO__> line 671.
cleaning up
killing machine (pid 597)
(0.00 seconds)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/wz3gwdg7c0kysbb7c9npx0pkgd0vazfz-vm-test-run-dynomite.drv' failed with exit code 255
error: build of '/nix/store/wz3gwdg7c0kysbb7c9npx0pkgd0vazfz-vm-test-run-dynomite.drv' failed
```
