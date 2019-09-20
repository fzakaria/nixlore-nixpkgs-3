From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEMU segfault when a test VM is interactively started
Date: Fri, 20 Sep 2019 15:56:20 +0000
Message-ID: <69158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69158
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On the branch 19.09, when i start a test interactively, the QEMU process segfaults.
It works well when executed non interactively.

**To Reproduce**
```
$ git checkout 4fd551ee2f1
$ nix-build nixos/tests/simple.nix -A driver
$ ./result/bin/nixos-run-vms 
starting VDE switch for network 1
running the VM test script
starting all VMs
machine: starting vm
machine: QEMU running (pid 18179)
(0.07 seconds)
waiting for all VMs to finish
machine: waiting for the VM to power off
(0.10 seconds)
(0.10 seconds)
(0.17 seconds)
collecting coverage data
(0.00 seconds)
syncing
(0.00 seconds)
test script finished in 0.17s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
(0.00 seconds)
```
In the kernel logs, i can see:
```
[ 2110.889976] qemu-system-x86[18179]: segfault at 0 ip 00007fabf5618ae0 sp 00007ffca850dc68 error 6 in libc-2.27.so[7fabf54e8000+13d000]
[ 2110.889988] Code: fe 6f 06 c5 fe 6f 4e 20 c5 fe 6f 56 40 c5 fe 6f 5e 60 c5 fe 6f 64 16 e0 c5 fe 6f 6c 16 c0 c5 fe 6f 74 16 a0 c5 fe 6f 7c 16 80 <c5> fe 7f 07 c5 fe 7f 4f 20 c5 fe 7f 57 40 c5 fe 7f 5f 60 c5 fe 7f
```
**Additional context**
The host kernel is `4.19.74` and the nixpkgs commit of the NixOS deployment is `51bc28fd29d689b6a1e8c663aa7113f9cb6a26ba` (release 19.03).

It seems to be working fine for a friend of mine, so it may be related to the execution environment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69158
