From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: timesyncd times out while waiting from server response
Date: Fri, 10 Mar 2017 13:08:31 +0000
Message-ID: <23708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23708
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my desktop machine on NixOS, my system clock is lagging and not being synchronized.
I had this problem on 16.09 and I still have it on 17.03beta143.fba286e (Gorilla).

This is what I get with `journalctl -b 0 | grep timesyncd` (the log goes on longer like that):

```
mars 10 13:11:30 dell-desktop-theo audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-timesyncd comm="systemd" exe="/nix/store/4mhj2swvnacffi9zyj54gd5ig343jwga-systemd-232/lib/systemd/systemd" hostname=? a
ddr=? terminal=? res=success'
mars 10 13:12:16 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 103.20.91.62:123 (2.nixos.pool.ntp.org).
mars 10 13:12:26 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 198.55.111.50:123 (2.nixos.pool.ntp.org).
mars 10 13:12:36 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 213.251.52.234:123 (2.nixos.pool.ntp.org).
mars 10 13:12:47 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 188.227.227.31:123 (2.nixos.pool.ntp.org).
mars 10 13:12:57 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 212.83.184.186:123 (3.nixos.pool.ntp.org).
mars 10 13:13:07 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 62.210.28.176:123 (3.nixos.pool.ntp.org).
mars 10 13:13:17 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 195.154.79.192:123 (3.nixos.pool.ntp.org).
mars 10 13:13:28 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 194.57.169.1:123 (3.nixos.pool.ntp.org).
mars 10 13:14:10 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 195.154.189.15:123 (0.nixos.pool.ntp.org).
mars 10 13:14:20 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 92.222.82.98:123 (0.nixos.pool.ntp.org).
mars 10 13:14:31 dell-desktop-theo systemd-timesyncd[602]: Timed out waiting for reply from 212.85.158.10:123 (0.nixos.pool.ntp.org).
```

`nixos-option services.timesyncd.enable` confirms that the value is set to `true` which is the default.

This issue is especially annoying given that I cannot fix it manually. Issuing `timedatectl set-time "2017-03-10 13:55:00"` gives me:

    Failed to set time: Changing system settings via systemd is not supported on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23708
