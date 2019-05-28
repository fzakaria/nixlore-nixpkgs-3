From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS tests waitForUnit does not handle oneshots
Date: Tue, 28 May 2019 12:49:54 +0000
Message-ID: <62155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62155
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`$machine->waitForUnit(<oneshot>)`  fails when waiting for a unit that
doesn't linger after activating.  I need a way to test that a oneshot fired, but
I currently can't do that.

### Steps to reproduce

The following test https://github.com/NixOS/nixpkgs/commit/55fb87d2b871db9f4bcb0e79651acf0228c9de52

fails with:
```
machine# [    7.379766] hello[606]: Hello, world!
(sic)
machine# [    8.686200] systemd[1]: Reached target Multi-User System.
machine# [    8.690688] systemd[1]: Startup finished in 3.896s (kernel) + 4.760s (userspace) = 8.656s.
machine: running command: systemctl --no-pager show "hello.service"

machine: running command: systemctl --no-pager show "hello.service"
machine: exit status 0
(0.05 seconds)
machine: running command: systemctl list-jobs --full 2>&1
machine: exit status 0
(0.03 seconds)
machine: running command: systemctl --no-pager show "hello.service"
machine: exit status 0
(0.03 seconds)
(10.65 seconds)
error: unit ‘hello.service’ is inactive and there are no pending jobs
(10.65 seconds)
unit ‘hello.service’ is inactive and there are no pending jobs
cleaning up
killing machine (pid 597)
(0.00 seconds)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/x1vijpwc2pqdmx2rpssmviifafxjb65d-vm-test-run-oneshot.drv' failed with exit code 255
error: build of '/nix/store/x1vijpwc2pqdmx2rpssmviifafxjb65d-vm-test-run-oneshot.drv' failed

```
eventhough the oneshot did fire

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62155
