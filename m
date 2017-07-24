From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test failures
Date: Mon, 24 Jul 2017 03:11:22 +0000
Message-ID: <27605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27605
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking at logs like this one:

https://nix-cache.s3.amazonaws.com/log/nghad0vzpmvb7d5g6ca4jsn0a6mrdyw5-vm-test-run-natWithFirewall.drv

```
[...]
syncing
router: running command: sync
router: exit status 0
client: running command: sync
client: exit status 0
server: running command: sync
server: exit status 0
test script finished in 41.62s
cleaning up
killing router (pid 79)
killing client (pid 89)
killing server (pid 101)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde2.ctl': Directory not empty
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```

Do the builds/tests fail because of some directory that cannot be removed?
I was just trying to see what I could do to make the tests pass and some of these failures, I see nothing particularly wrong except for those `vde_switch` outputs at the bottom.
Any ideas?

A comment in #11865 seems to suggest this may be an issue with hard disk space.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27605
