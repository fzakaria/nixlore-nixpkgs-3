From: "wilkis3" <wilkis3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Greenflash Slack Videoconference
Date: Fri, 03 Apr 2020 09:25:07 +0000
Message-ID: <84176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84176
X-GitHub-Login: wilkis3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Slack video conference hang up after few minutes.

**To Reproduce**
Steps to reproduce the behavior:
1. Join video meeting
2. Talking few minutes
3. Video conference crashed with green flash
4. Slack application still running

**Expected behavior**
Video conference still running

**Additional context**
##### Journald
```
Apr 03 10:49:09 woodstock systemd[1]: Started Process Core Dump (PID 1403/UID 0).
-- Subject: Unit systemd-coredump@2-1403-0.service has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit systemd-coredump@2-1403-0.service has finished starting up.
--
-- The start-up result is RESULT.
Apr 03 10:49:13 woodstock systemd-coredump[1404]: Process 29294 (slack) of user 1000 dumped core.
-- Subject: Process 29294 (slack) dumped core
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- Documentation: man:core(5)
--
-- Process 29294 (slack) crashed and dumped core.
--
-- This usually indicates a programming error in the crashing program and
-- should be reported to its vendor as a bug.
Apr 03 10:49:13 woodstock systemd[1]: systemd-coredump@2-1403-0.service: Succeeded.
Apr 03 10:49:13 woodstock systemd[1]: systemd-coredump@2-1403-0.service: Consumed 3.508s CPU time, no IP traffic.
-- Subject: Resources consumed by unit runtime
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- The unit systemd-coredump@2-1403-0.service completed and consumed the indicated resources.
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28-hardened, NixOS, 19.09.2350.d011e474945 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(woodstock): `"nixos-19.03beta171781.91cb80e4397"`
 - channels(root): `"nixos-19.09.2350.d011e474945, nixpkgs-20.03pre201329.f1682a7f126"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84176
