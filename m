From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nscd complaining about not finding `/etc/netgroup`
Date: Thu, 12 Sep 2019 17:59:09 +0000
Message-ID: <68603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68603
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm a little bit unsure if this is a bug or an expected behavior. At least is stumbled over it during my NixOS evaluation. At least it's a little bit disturbing when evaluating `journalctl` logs.
```
[demo@nixos:~/dev/nix]$ systemctl status nscd.service 
● nscd.service - Name Service Cache Daemon
   Loaded: loaded (/nix/store/n1zxsrw4sx0gjvhwrg6imx41nl2kfh8q-unit-nscd.service/nscd.service; enabled; vendor preset: enabled)
   Active: active (running) since Thu 2019-09-12 17:52:21 UTC; 40s ago
  Process: 30228 ExecStartPost=/nix/store/04d3vxdwbmspa0g387n12vfv681knqf6-unit-script-nscd-post-start (code=exited, status=0/SUCCESS)
  Process: 30216 ExecStart=nscd (code=exited, status=0/SUCCESS)
  Process: 30212 ExecStartPre=/nix/store/8hl85l1fny0zx29w2q339br947hwfbnp-unit-script-nscd-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 30217 (nscd)
    Tasks: 11 (limit: 4723)
   Memory: 2.5M
   CGroup: /system.slice/nscd.service
           └─30217 nscd

Sep 12 17:52:21 nixos nscd[30217]: 30217 monitoring file `/etc/hosts` (4)
Sep 12 17:52:21 nixos nscd[30217]: 30217 monitoring directory `/etc` (2)
Sep 12 17:52:21 nixos nscd[30217]: 30217 monitoring file `/etc/resolv.conf` (5)
Sep 12 17:52:21 nixos nscd[30217]: 30217 monitoring directory `/etc` (2)
Sep 12 17:52:21 nixos nscd[30217]: 30217 monitoring file `/etc/services` (6)
Sep 12 17:52:21 nixos nscd[30217]: 30217 monitoring directory `/etc` (2)
Sep 12 17:52:21 nixos nscd[30217]: 30217 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
Sep 12 17:52:21 nixos nscd[30217]: 30217 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
Sep 12 17:52:21 nixos systemd[1]: Started Name Service Cache Daemon.
```

**To Reproduce**
Default installation of NixOS 19.03.

**Expected behavior**
Option 1) https://nixos.org/nixos/options.html#services.nscd.config should disable `netgroup` caching
Option 2) If no `/etc/netgroup` file exist an empty one should be created

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68603
