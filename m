From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspend results in reboot
Date: Tue, 26 Apr 2016 14:41:50 +0000
Message-ID: <15009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15009
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suspend on my laptop suddenly stopped working. The machine powers off instead of suspending.

Output from journalctl:
```
Apr 26 10:24:30 renzo systemd-logind[787]: Lid closed.
Apr 26 10:24:30 renzo systemd-logind[787]: Suspending...
Apr 26 10:24:31 renzo systemd[1]: Starting Pre-Sleep Actions...
Apr 26 10:24:31 renzo systemd[1]: Started Pre-Sleep Actions.
Apr 26 10:24:31 renzo audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=pre-sleep comm="systemd" exe="/nix/store/ncx9b20bpm584kbrp2gvzmdvsgvmgj2c-systemd-229/lib/sy
Apr 26 10:24:31 renzo audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=pre-sleep comm="systemd" exe="/nix/store/ncx9b20bpm584kbrp2gvzmdvsgvmgj2c-systemd-229/lib/sys
Apr 26 10:24:31 renzo systemd[1]: Reached target Sleep.
Apr 26 10:24:31 renzo kernel: audit: type=1130 audit(1461680671.004:337): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=pre-sleep comm="systemd" exe="/nix/store/ncx9b20bpm584kbrp2gvzmd
Apr 26 10:24:31 renzo kernel: audit: type=1131 audit(1461680671.004:338): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=pre-sleep comm="systemd" exe="/nix/store/ncx9b20bpm584kbrp2gvzmd
Apr 26 10:24:31 renzo systemd[1]: Starting Suspend...
Apr 26 10:24:31 renzo systemd-sleep[2904]: Suspending system...
-- Reboot --
Apr 26 10:24:57 renzo systemd-journald[469]: Runtime journal (/run/log/journal/) is 8.0M, max 189.2M, 181.2M free.
Apr 26 10:24:57 renzo systemd-journald[469]: System journal (/var/log/journal/) is 1.3G, max 4.0G, 2.6G free.
Apr 26 10:24:57 renzo systemd-journald[469]: Time spent on flushing to /var is 785us for 2 entries.
Apr 26 10:24:57 renzo kernel: Initializing cgroup subsys cpuset
Apr 26 10:24:57 renzo kernel: Initializing cgroup subsys cpu
Apr 26 10:24:57 renzo kernel: Initializing cgroup subsys cpuacct
Apr 26 10:24:57 renzo kernel: Linux version 4.4.6 (nixbld@localhost) (gcc version 4.9.3 (GCC) ) #1-NixOS SMP Wed Mar 16 15:43:17 UTC 2016
```
Version info:
```
chris@renzo ~> nixos-version
16.09pre79453.32b7b00 (Flounder)
chris@renzo ~> nix-env --version
nix-env (Nix) 1.11.2
chris@renzo ~> nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre79453.32b7b00"
```
The machine is a Dell XPS 13. My NixOS config uses the unstable channel (because the wifi requires kernel version >= 4.4).

Bizarrely, the problem still occurs even if I boot into any previously-working NixOS build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15009
