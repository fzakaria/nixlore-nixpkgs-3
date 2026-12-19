From: "andreaaazo" <andreaaazo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: execute blocks until globalTimeout when the backdoor shell dies
Date: Sat, 19 Dec 2026 07:55:42 +0000
Message-ID: <604564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604564
X-GitHub-Login: andreaaazo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

`QemuMachine._execute` sends a command to the backdoor shell, then waits for its output in `_next_newline_closed_block_from_shell`, whose `self.shell.recv(4096)` has no timeout on the host side. The only timeout of a command is the `timeout <seconds>` that `_shell_command` puts in front of it, and that one runs inside the guest.

When the backdoor shell and its children die in the guest, for instance killed by the kernel's OOM killer, nothing writes to the socket any more and nothing closes it, since QEMU keeps the host side of the console open. The call then blocks until `globalTimeout`, and the test ends with only `timeout reached; test terminating...`, which names neither the command nor the lost shell.

### Steps to reproduce

Seen in a NixOS test that fills the memory of a 2 GiB VM on purpose, with `vm.panic_on_oom = 0`. After the kernel killed the measured program, it went on killing other processes while that program exited, among them `base64`, `timeout`, `systemd-run` and `bash` of `backdoor.service`. The pending `machine.execute` never returned, and the test stopped only at its `globalTimeout` of 1200 s, about 19 minutes later.

A reproducer derived from the code, **not run**:
```nix
let
  nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/14ceea29e51d0a93c8c4fd332d21da99e42c74e8.tar.gz";
  pkgs = import nixpkgs {
    config = { };
    overlays = [ ];
  };
in
pkgs.testers.runNixOSTest {
  name = "lost-backdoor-shell";
  globalTimeout = 300;
  nodes.machine = { };
  testScript = ''
    machine.wait_for_unit("multi-user.target")
    machine.execute("systemctl kill --signal=SIGKILL backdoor.service", timeout=10)
  '';
}
```
1. Build it with `nix-build` and run the test.
2. `machine.execute` should fail after its own timeout of 10 s; I expect it to block until the global timeout of 300 s.

### Expected behaviour

`execute` fails soon after its own `timeout` when the shell stops answering, with an error that names the command and says that the backdoor shell is gone. For example, a deadline on the host side of the reads in `_execute`, a margin above the timeout of the command.

### Relevant log output
```
[   54.322793] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/run-p864-i865.service,task=fio,pid=866,uid=0
[   65.225363] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/backdoor.service,task=base64,pid=862,uid=0
[   73.128113] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/backdoor.service,task=timeout,pid=860,uid=0
[  107.733978] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/backdoor.service,task=bash,pid=861,uid=0
[1200.00s] timeout reached; test terminating...
```
### Additional context

In `nixos/lib/test-driver/src/test_driver/machine/__init__.py` at 14ceea29e51d0a93c8c4fd332d21da99e42c74e8:

- `_shell_command` (lines 1256-1276) puts `timeout` in front of the command, inside the guest.
- `_execute` (lines 1278-1303) reads the output and then the exit status with `_next_newline_closed_block_from_shell` (lines 1205-1219), a `recv` with no timeout that returns only on a newline or at end of file.

`backdoor.service` sets no `OOMScoreAdjust` (`nixos/modules/testing/test-instrumentation.nix`), so a test that drives its guest out of memory with `vm.panic_on_oom = 0` can lose its shell this way.

### System metadata

Not from a workstation: seen on a GitHub-hosted runner, `ubuntu-26.04`, x86_64-linux with KVM, Nixpkgs 23bf3288d87fd6d46b0f2ef6e7050b770839f5d6 (2026-12-16), Linux 6.18.68 in the guest. The code above is the same on master at 14ceea29e51d0a93c8c4fd332d21da99e42c74e8 (2026-12-19).

---

- [x] I assert that this is a bug and not a support request.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604564
