From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reboot -f takes ages, services don't exit, and ksoftirqd using lots of CPU.
Date: Sun, 03 Dec 2017 20:12:32 +0000
Message-ID: <32284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32284
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

reboot -f takes ages, but at last does reboot.
While reboot is in progress, the machine is extremely sluggish, but it's possible to check the processes using "ps aux" using ssh.

New machine, new install.  Might be hardware/bios issue.  Fresh kernel.

### Steps to reproduce

kernel 4.15rc1 (haven't tested anything else).
X enabled.  unstable channel.  otherwise pretty vanilla.

## Technical details

ksoftirqd/0 CPU usage is interesting.
```
[root@nixos:~]# ps auxw
USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root         1  5.5  0.0  59712  8020 ?        Rs   20:59   0:11 systemd
root         2  0.0  0.0      0     0 ?        S    20:59   0:00 [kthreadd]
root         3  4.5  0.0      0     0 ?        I    20:59   0:08 [kworker/0:0]
root         4  0.0  0.0      0     0 ?        I<   20:59   0:00 [kworker/0:0H]
root         5  0.0  0.0      0     0 ?        I    20:59   0:00 [kworker/u4:0]
root         6  0.0  0.0      0     0 ?        I<   20:59   0:00 [mm_percpu_wq]
root         7 29.8  0.0      0     0 ?        S    20:59   0:59 [ksoftirqd/0]
root         8  0.1  0.0      0     0 ?        I    20:59   0:00 [rcu_sched]
root         9  0.0  0.0      0     0 ?        I    20:59   0:00 [rcu_bh]
root        10  0.0  0.0      0     0 ?        S    20:59   0:00 [migration/0]
root        11  0.0  0.0      0     0 ?        S    20:59   0:00 [cpuhp/0]
root        12  0.0  0.0      0     0 ?        S    20:59   0:00 [cpuhp/1]
root        13  0.0  0.0      0     0 ?        R    20:59   0:00 [migration/1]
root        14  0.0  0.0      0     0 ?        S    20:59   0:00 [ksoftirqd/1]
root        15  0.0  0.0      0     0 ?        I    20:59   0:00 [kworker/1:0]
root        16  0.0  0.0      0     0 ?        I<   20:59   0:00 [kworker/1:0H]
root        17  0.0  0.0      0     0 ?        S    20:59   0:00 [kdevtmpfs]
root        18  0.0  0.0      0     0 ?        I<   20:59   0:00 [netns]
root        19  0.0  0.0      0     0 ?        S    20:59   0:00 [rcu_tasks_kthre]
root        20  0.0  0.0      0     0 ?        S    20:59   0:00 [kauditd]
root        21  0.0  0.0      0     0 ?        I    20:59   0:00 [kworker/0:1]
root        22  0.0  0.0      0     0 ?        S    20:59   0:00 [khungtaskd]
root        23  0.0  0.0      0     0 ?        S    20:59   0:00 [oom_reaper]
root        24  0.0  0.0      0     0 ?        I<   20:59   0:00 [writeback]
root        25  0.0  0.0      0     0 ?        S    20:59   0:00 [kcompactd0]
root        26  0.0  0.0      0     0 ?        SN   20:59   0:00 [ksmd]
root        27  0.0  0.0      0     0 ?        SN   20:59   0:00 [khugepaged]
root        28  0.0  0.0      0     0 ?        I<   20:59   0:00 [crypto]
root        29  0.0  0.0      0     0 ?        I<   20:59   0:00 [kintegrityd]
root        30  0.0  0.0      0     0 ?        I<   20:59   0:00 [kblockd]
root        31  0.0  0.0      0     0 ?        R    20:59   0:00 [kworker/1:1]
root        32  0.0  0.0      0     0 ?        I<   20:59   0:00 [devfreq_wq]
root        33  0.0  0.0      0     0 ?        I<   20:59   0:00 [watchdogd]
root        34  0.0  0.0      0     0 ?        S    20:59   0:00 [kswapd0]
root        48  0.0  0.0      0     0 ?        I<   20:59   0:00 [kthrotld]
root       101  0.0  0.0      0     0 ?        I<   20:59   0:00 [ata_sff]
root       102  0.0  0.0      0     0 ?        S    20:59   0:00 [scsi_eh_0]
root       103  0.0  0.0      0     0 ?        I<   20:59   0:00 [scsi_tmf_0]
root       104  0.0  0.0      0     0 ?        S    20:59   0:00 [scsi_eh_1]
root       105  0.0  0.0      0     0 ?        I<   20:59   0:00 [scsi_tmf_1]
root       106  0.0  0.0      0     0 ?        S    20:59   0:00 [scsi_eh_2]
root       107  0.0  0.0      0     0 ?        I<   20:59   0:00 [scsi_tmf_2]
root       108  0.0  0.0      0     0 ?        S    20:59   0:00 [scsi_eh_3]
root       109  0.0  0.0      0     0 ?        I<   20:59   0:00 [scsi_tmf_3]
root       110  0.0  0.0      0     0 ?        I    20:59   0:00 [kworker/u4:1]
root       111  0.2  0.0      0     0 ?        R    20:59   0:00 [kworker/u4:2]
root       112  9.3  0.0      0     0 ?        I    20:59   0:18 [kworker/u4:3]
root       113  0.0  0.0      0     0 ?        I    20:59   0:00 [kworker/u4:4]
root       115  0.0  0.0      0     0 ?        I    20:59   0:00 [kworker/0:2]
root       117  0.7  0.0      0     0 ?        I<   20:59   0:01 [kworker/0:1H]
root       141  4.5  0.0      0     0 ?        S    20:59   0:08 [jbd2/sda3-8]
root       142  0.0  0.0      0     0 ?        I<   20:59   0:00 [ext4-rsv-conver]
root       143  0.0  0.0      0     0 ?        S    20:59   0:00 [scsi_eh_4]
root       144  0.0  0.0      0     0 ?        I<   20:59   0:00 [scsi_tmf_4]
root       145  0.0  0.0      0     0 ?        S    20:59   0:00 [usb-storage]
root       403  0.0  0.0      0     0 ?        I<   20:59   0:00 [ipv6_addrconf]
root       423  0.0  0.0      0     0 ?        I    20:59   0:00 [kworker/1:2]
root       424  0.3  0.0  35088  4088 ?        Rs   20:59   0:00 /nix/store/5ijmyixzs9a21rv58dz7ncbanybkibmk-systemd-234/lib/systemd/systemd-udevd
root       445  4.3  0.0      0     0 ?        I    20:59   0:08 [kworker/0:3]
systemd+   481  4.4  0.0 116844  3868 ?        Ssl  20:59   0:08 /nix/store/5ijmyixzs9a21rv58dz7ncbanybkibmk-systemd-234/lib/systemd/systemd-timesyncd
root       483  0.0  0.0      0     0 ?        S    20:59   0:00 [irq/122-mei_me]
root       484  0.0  0.0      0     0 ?        I<   20:59   0:00 [acpi_thermal_pm]
root       490  0.0  0.0      0     0 ?        I<   20:59   0:00 [cfg80211]
root       499  5.8  0.0      0     0 ?        I    20:59   0:11 [kworker/0:4]
root       528  0.0  0.0      0     0 ?        I<   20:59   0:00 [kworker/1:1H]
root       536  0.0  0.0      0     0 ?        I<   20:59   0:00 [ttm_swap]
root       537  0.0  0.0      0     0 ?        S    20:59   0:00 [gfx]
root       538  0.0  0.0      0     0 ?        S    20:59   0:00 [comp_1.0.0]
root       539  0.0  0.0      0     0 ?        S    20:59   0:00 [comp_1.1.0]
root       540  0.0  0.0      0     0 ?        S    20:59   0:00 [comp_1.2.0]
root       541  0.0  0.0      0     0 ?        S    20:59   0:00 [comp_1.3.0]
root       542  0.0  0.0      0     0 ?        S    20:59   0:00 [comp_1.0.1]
root       543  0.0  0.0      0     0 ?        S    20:59   0:00 [comp_1.1.1]
root       544  0.0  0.0      0     0 ?        S    20:59   0:00 [comp_1.2.1]
root       545  0.0  0.0      0     0 ?        S    20:59   0:00 [comp_1.3.1]
root       546  0.0  0.0      0     0 ?        S    20:59   0:00 [sdma0]
root       547  0.0  0.0      0     0 ?        S    20:59   0:00 [sdma1]
root       548  0.0  0.0      0     0 ?        S    20:59   0:00 [uvd]
root       549  0.0  0.0      0     0 ?        S    20:59   0:00 [uvd_enc0]
root       550  0.0  0.0      0     0 ?        S    20:59   0:00 [uvd_enc1]
root       551  0.0  0.0      0     0 ?        S    20:59   0:00 [vce0]
root       552  0.0  0.0      0     0 ?        S    20:59   0:00 [vce1]
root       553  0.0  0.0      0     0 ?        S    20:59   0:00 [vce2]
root       554  0.0  0.0      0     0 ?        I<   20:59   0:00 [dm_timer_queue]
root       561  0.0  0.0   4348   204 ?        Ss   20:59   0:00 /nix/store/fnpw0w32c03hbdz5ar0c0kp4idbj21q7-rng-tools-5/sbin/rngd -f -v
root       564  6.1  0.0  42824  5796 ?        Ss   20:59   0:12 wpa_supplicant -s -u -Dnl80211,wext -c /etc/wpa_supplicant.conf -iwlp0s20f0u4
root       581  0.0  0.0  22352  3176 ?        Ss   20:59   0:00 /nix/store/9gqjqdg9j1c7a8cwcrq9jhazym84nldj-openssh-7.6p1/bin/sshd -f /nix/store/9gyp9g5bfqgfp7cs07zlmyjqyndxhrpf-sshd_config
root       601  4.0  0.0  36028  4476 ?        Ss   20:59   0:07 /nix/store/5ijmyixzs9a21rv58dz7ncbanybkibmk-systemd-234/lib/systemd/systemd-logind
root       602  0.0  0.0  61288  3264 tty1     Ss   20:59   0:00 /nix/store/kfp7m2s19fr8kc7x7gn87rpbdxmhg8sa-shadow-4.5/bin/login --
message+   608  0.8  0.0  28280  2732 ?        Ss   20:59   0:01 /nix/store/vqbaa0zjnw0sazg48qki0wwv707kz2qj-dbus-1.10.24/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activat
root       626  0.1  0.2 128584 22380 ?        Ss   20:59   0:00 /nix/store/rsdk5k41kj7x03msdifwld7wwd0np9jb-slim-1.3.6/bin/slim
root       627  0.2  0.0      0     0 ?        D    20:59   0:00 [RTW_CMD_THREAD]
root       631  0.2  0.7 827996 58880 tty7     Ssl+ 21:00   0:00 /nix/store/ks3wzy2yqhnfr9i05jwcw0zd72zjnhn0-xorg-server-1.19.5/bin/X -config /nix/store/hr53av8hs76slfwqbvbijajbfk1r0x89-xserver.conf -xkbd
nscd       694  1.0  0.0 573772  2372 ?        Ssl  21:00   0:02 nscd
root       704  5.0  0.0  17476  2004 ?        Ss   21:00   0:09 dhcpcd -w --quiet --config /nix/store/83az40pdsk0ishach60vcv0f99rqjks5-dhcpcd.conf
root       744  2.9  0.0  66692  5728 ?        Ss   21:00   0:05 sshd: root@pts/0
root       746  0.4  0.0  49928  6156 ?        Ss   21:00   0:00 /nix/store/5ijmyixzs9a21rv58dz7ncbanybkibmk-systemd-234/lib/systemd/systemd --user
root       747  0.0  0.0  79200  2724 ?        S    21:00   0:00 (sd-pam)
root       751  0.4  0.0 129912  7608 pts/0    Ss   21:00   0:00 -bash
root       755  7.0  0.0 275376  3032 ?        RLsl 21:00   0:12 /nix/store/5591ap9bwx9a7y8gc2m7lnadcf3bgvrl-gnupg-2.2.3/bin/gpg-agent --supervised
root       773  0.0  0.0 129936  7576 tty1     S    21:00   0:00 -bash
root       793  157  0.0 147148  3172 tty1     R+   21:00   4:33 reboot -f
root       799 29.0  0.0 121032  2256 pts/0    R+   21:02   0:07 ps auxw
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-rc1, NixOS, 18.03.git.420a6ad (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - nixpkgs: `/root/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32284
