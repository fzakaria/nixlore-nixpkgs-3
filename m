From: "Daaboulex" <Daaboulex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ananicy: cgroup workaround breaking polkit
Date: Wed, 16 Dec 2026 15:31:28 +0000
Message-ID: <603237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603237
X-GitHub-Login: Daaboulex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Hi, this is my first time reporting something like this, so I wanted to open this issue I ran into. I was setting up the new Easy Anti-Cheat signed kernel to see whether games like Fortnite could run. An Easy Anti-Cheat installer failed with "pkexec auth failed" every time I tried. It only worked after I set `services.ananicy.settings.cgroup_realtime_workaround` to false. I tracked this down utilizing AI assistance, which also wrote the test below. I understand the maintainer burden, so if there is anything I can do to help, let me know. I'm also not sure whether this belongs in the NixOS ananicy module or upstream in ananicy-cpp itself. Any input, any advice would be appreciated here, and thank you in advance.

### Steps to reproduce
```console
nix build --impure -f ananicy-realtime-workaround-test.nix driver
./result/bin/nixos-test-driver
```
ananicy-realtime-workaround-test.nix
```nix
{
  nixpkgs ? builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/39b5f66b5e5b20ccd09f8bb68dfb44126068fe94.tar.gz";
    sha256 = "sha256-vrZ57D6py3H5lm1PIVOoIsn2MKetRMkXCz/YKuyb19A=";
  },
}:
let
  pkgs = import nixpkgs { system = builtins.currentSystem; };
  node =
    workaround:
    { pkgs, lib, ... }:
    {
      services.ananicy = {
        enable = true;
        package = pkgs.ananicy-cpp;
        rulesProvider = pkgs.ananicy-cpp;
        settings = {
          loglevel = "debug";
        }
        // lib.optionalAttrs (!workaround) { cgroup_realtime_workaround = false; };
      };
      services.getty.autologinUser = "alice";
      users.users.alice.isNormalUser = true;
      security.pam.loginLimits = [
        {
          domain = "alice";
          type = "-";
          item = "rtprio";
          value = "99";
        }
      ];
      security.polkit.enable = true;
      environment.systemPackages = [ pkgs.polkit ];
      virtualisation.cores = 1;
      virtualisation.memorySize = 1024;
    };
in
pkgs.testers.runNixOSTest {
  name = "ananicy-realtime-workaround";
  nodes.on = node true;
  nodes.off = node false;
  testScript = ''
    def realtime_sleep(m):
        m.wait_for_unit("ananicy-cpp.service")
        m.wait_until_succeeds("pgrep -u alice -x bash")
        m.send_chars("chrt -f 1 sleep 600 &\n")
        pid = m.wait_until_succeeds("pgrep -u alice -x sleep").strip()
        m.log(m.succeed(f"chrt -p {pid}"))
        m.log("cgroup at start: " + m.succeed(f"cat /proc/{pid}/cgroup").strip())
        return pid

    def report(m, pid):
        m.log("kernel RT_GROUP_SCHED: " + m.succeed("zcat /proc/config.gz | grep RT_GROUP_SCHED || true").strip())
        m.log("cgroup now: " + m.succeed(f"cat /proc/{pid}/cgroup").strip())
        status, out = m.execute(f"busctl call org.freedesktop.login1 /org/freedesktop/login1 org.freedesktop.login1.Manager GetSessionByPID u {pid} 2>&1")
        m.log(f"logind GetSessionByPID exit {status}: {out.strip()}")
        status, out = m.execute(f"pkcheck --action-id org.freedesktop.login1.power-off --process {pid} 2>&1")
        m.log(f"polkit pkcheck exit {status}: {out.strip()}")

    start_all()

    with subtest("workaround on: the realtime process leaves its session"):
        pid = realtime_sleep(on)
        on.wait_until_succeeds(f"grep -qx '0::/' /proc/{pid}/cgroup", timeout=150)
        on.log(on.succeed("journalctl -u ananicy-cpp -o cat | grep -E 'cgroup_realtime_workaround|Moving realtime process' || true"))
        report(on, pid)
        on.fail(f"busctl call org.freedesktop.login1 /org/freedesktop/login1 org.freedesktop.login1.Manager GetSessionByPID u {pid}")
        on.fail(f"pkcheck --action-id org.freedesktop.login1.power-off --process {pid}")

    with subtest("workaround off: the realtime process keeps its session"):
        pid = realtime_sleep(off)
        off.succeed("sleep 75")
        off.log(off.succeed("journalctl -u ananicy-cpp -o cat | grep -E 'cgroup_realtime_workaround|Moving realtime process' || true"))
        report(off, pid)
        off.succeed(f"grep -q 'session-' /proc/{pid}/cgroup")
        off.succeed(f"busctl call org.freedesktop.login1 /org/freedesktop/login1 org.freedesktop.login1.Manager GetSessionByPID u {pid}")
        off.succeed(f"pkcheck --action-id org.freedesktop.login1.power-off --process {pid}")
  '';
}
```
### Expected behaviour

Hopefully this change fixes polkit breakage causing Easy Anti-Cheat permission issues, and probably in other applications besides this.

### Screenshots

_No response_

### Relevant log output
```console
# VM, cgroup_realtime_workaround = true (module default)
on: pid 802's current scheduling policy: SCHED_FIFO
on: kernel RT_GROUP_SCHED: # CONFIG_RT_GROUP_SCHED is not set
[debug] Moving realtime process chrt(802) to root cgroup
on: cgroup now: 0::/
on: logind GetSessionByPID exit 1: Call failed: PID 802 does not belong to any known session
on: polkit pkcheck exit 2: polkit\56result=auth_admin_keep

# VM, cgroup_realtime_workaround = false
off: pid 789's current scheduling policy: SCHED_FIFO
off: kernel RT_GROUP_SCHED: # CONFIG_RT_GROUP_SCHED is not set
off: cgroup now: 0::/user.slice/user-1000.slice/session-1.scope
off: logind GetSessionByPID exit 0: o "/org/freedesktop/login1/session/_31"
off: polkit pkcheck exit 0:

# Easy Anti-Cheat setup log (UTC), cgroup_realtime_workaround = true
[EAC Setup] [78959] [21:51:08] [Info] [62464] Root privileges required. Running install with pkexec.
[EAC Setup] [78959] [21:51:08] [Err!] [62464] pkexec auth failed.
[EAC Setup] [78959] [21:51:08] [Err!] Operation failed with 2.
[EAC Setup] [100997] [22:03:43] [Err!] [21504] pkexec auth failed.

# Easy Anti-Cheat setup log (UTC), cgroup_realtime_workaround = false
ananicy-cpp[1627]: [info] Config cgroup_realtime_workaround: false
[EAC Setup] [13141] [22:08:22] [Info] [54272] Root privileges required. Running install with pkexec.
[EAC Setup] [13214] [22:08:26] [Info] [21120] Operation succeeded.
[EAC Setup] [13141] [22:08:26] [Info] [54272] Operation succeeded.
```
### Additional context

- https://github.com/NixOS/nixpkgs/pull/586732#issuecomment-7231532621
- https://github.com/NixOS/nixpkgs/pull/586732#issuecomment-7232818804
- #150060
- #153762
- https://docs.kernel.org/admin-guide/cgroup-v2.html#cpu
  > With CONFIG_RT_GROUP_SCHED disabled, this limitation does not apply
- https://github.com/CachyOS/ananicy-rules/blob/a781d2c5d962c375ba189dec49f6e6633eaebc5a/ananicy.conf#L26
  > NOTE: may introduce issues, for example with polkit
- pkgs/os-specific/linux/kernel/common-config.nix: `RT_GROUP_SCHED = no;`
- ananicy-cpp 1.2.0, src/worker.cpp:
```cpp
if (is_realtime && config->cgroup_realtime_workaround() &&
    is_affected_by_cgroup_bug) {
  spdlog::debug("Moving realtime process {}({}) to root cgroup", p.name,
                p.pid);
  control_groups::add_pid_to_cgroup(p.pid, "");
}
```
### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9-cachyos-lto, NixOS, 27.05 (Axolotl), 27.05.20261213.39b5f66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/vgmdc5mrvn9byp027m0pyj4rixgciw5r-source`
```
### Notify maintainers

@Artturin @JohnRTitor

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [X] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603237
