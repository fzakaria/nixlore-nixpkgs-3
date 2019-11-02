From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make journald restart unconditionally when it crashes
Date: Sat, 02 Nov 2019 01:21:03 +0000
Message-ID: <72510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72510
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When the system is under memory pressure, `systemd-journald` often fails because is `malloc()`s fail, and shuts down (not this is diffent from the Linux OOM killer).

Then I observe on my system that it dies and is never restarted by systemd; I cannot see any logs because, well, journald is dead.

`systemctl cat systemd-journald.service` shows that it has `Restart = always` by default as provided by upstream systemd, but contrary to the name that is not enough to make a systemd service restart forever; it will give up after a couple of tries.

It needs `StartLimitIntervalSec = 0` in the unit config, otherwise the restart counter will prevent the service from retrying to restart indefinitely after a few tries.

Many NixOS services have this problem, but for `journald` it's especially severe because you can't investigate what is going on when `journald` itself stops working.

### Steps to reproduce

`for i in {1..50}; do kill $(pidof systemd-journald); sleep 0.1; echo $i; done`

After this, `systemctl status systemd-journald.service` will show that it's dead, and logging on the system will cease.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72510
