From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regressions due to patchelf: 0.9 -> 0.10
Date: Sat, 21 Sep 2019 14:45:35 +0000
Message-ID: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

During stage1:
Starting udev
[    0.589855] systemd-udevd[114]: Assertion 'resolve_name_timing >= 0 && resolve_name_timing < _RESOLVE_NAME_TIMING_MAX' failed at src/udev/udev-rules.c:1282, function udev_rules_new(). Aborting.

After this, the system is unable to mount any disks.

**To Reproduce**
Steps to reproduce the behavior:
1. nixpkgs 41af38f
2. boot

**Expected behavior**
A clear and concise description of what you expected to happen.
System boots.

**Additional context**
This is on a xen VM with the root pivoted. Config: https://gist.github.com/yorickvP/837cc52589b609803b0d28b3c3369e84

cc: @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69213
