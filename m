From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hostapd's place in systemd dependency tree.
Date: Fri, 28 Sep 2018 13:10:12 +0000
Message-ID: <45464.c425430594@nixpkgs.nixlore.dev>
In-Reply-To: <45464@nixpkgs.nixlore.dev>
References: <45464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45464#issuecomment-425430594
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clefru your patch does not work here

# probosed solution

merge our patches as this:

```
-         wantedBy = [ "network.target" ];
-￼         after = [ "${cfg.interface}-cfg.service" "nat.service" "bind.service" "dhcpd.service" "sys-subsystem-net-devices-${cfg.interface}.device" ];
+         after = [ "sys-subsystem-net-devices-${cfg.interface}.device" ];
+         bindTo = [ "sys-subsystem-net-devices-${cfg.interface}.device" ];
￼+         requiredBy = [ "network-link-${cfg.interface}.service" ];
```

i've tried with `requires` instead of `after` but it failed. i also tried `requriedBy` instead of `after` which also fails. so both might be wrong here.

these configs seem to use a combination of `after` and `bindTo`, see:

* https://unix.stackexchange.com/questions/401533/making-hostapd-work-with-systemd-networkd-using-a-bridge
* https://bbs.archlinux.org/viewtopic.php?id=154846
* https://github.com/RedPitaya/RedPitaya/blob/master/OS/debian/overlay/etc/systemd/system/hostapd%40.service

# with only your patch

patch:

```
-        wantedBy = [ "network.target" ];
￼
-￼         after = [ "${cfg.interface}-cfg.service" "nat.service" "bind.service" "dhcpd.service" "sys-subsystem-net-devices-${cfg.interface}.device" ];
+￼         bindsTo = [ "sys-subsystem-net-devices-${cfg.interface}.device" ];
￼+         requiredBy = [ "network-link-${cfg.interface}.service" ];
```

outcome:

```
[  OK  ] Reached target Basic System.
         Starting Link configuration of enp1s0...
         Starting NTP Daemon...
         Starting Name Service Cache Daemon...
         Starting Address configuration of enp1s0...
         Starting Cron Daemon...
[  OK  ] Started hostapd wireless AP.
         Starting Kernel Auditing...
[  OK  ] Started nixcloud.monitoring rule up… timer for mail.lastlog.de-BACKUP.
[  OK  ] Started Kernel Log Daemon.
[  OK  ] Started nixcloud.monitoring rule upload timer for apu-nixi-BACKUP.
[  OK  ] Reached target Timers.
[  OK  ] Started Create Volatile Files and Directories.
[  OK  ] Started Link configuration of enp1s0.
[  OK  ] Started Address configuration of enp1s0.
[  OK  ] Started Cron Daemon.
[  OK  ] Started Kernel Auditing.
[  OK  ] Started NTP Daemon.
[  OK  ] Reached target System Time Synchronized.
[  OK  ] Started Name Service Cache Daemon.
[  OK  ] Reached target User and Group Name Lookups.
         Starting Login Service...
[  OK  ] Reached target Host and Network Name Lookups.
[  OK  ] Stopped hostapd wireless AP.
[  OK  ] Started hostapd wireless AP.
[  OK  ] Started D-Bus System Message Bus.
[  OK  ] Found device QCA986x/988x 802.11ac Wireless Network Adapter.
[  OK  ] Started Login Service.
         Starting Link configuration of wlp4s0...
         Starting Address configuration of wlp4s0...
         Starting Load/Save RF Kill Switch Status...
[  OK  ] Started Load/Save RF Kill Switch Status.
[  OK  ] Started Address configuration of wlp4s0.
[  OK  ] Stopped hostapd wireless AP.
[  OK  ] Started hostapd wireless AP.
[  OK  ] Started Link configuration of wlp4s0.
         Starting Bridge Interface br0...
[  OK  ] Reached target All Network Interfaces (deprecated).
[  OK  ] Started Bridge Interface br0.
         Starting Networking Setup...
[  OK  ] Started Networking Setup
```

journalctl -u hostapd

```
-- Reboot --
Sep 28 14:34:49 apu-nixi systemd[1]: Started hostapd wireless AP.
Sep 28 14:34:49 apu-nixi hostapd[731]: Configuration file: /nix/store/n44xdhcw27a4g5lyvkw292bpfbncayzd-hostapd.conf
Sep 28 14:34:49 apu-nixi hostapd[731]: Could not read interface wlp4s0 flags: No such device
Sep 28 14:34:49 apu-nixi hostapd[731]: nl80211: Driver does not support authentication/association or connect commands
Sep 28 14:34:49 apu-nixi hostapd[731]: nl80211: deinit ifname=wlp4s0 disabled_11b_rates=0
Sep 28 14:34:49 apu-nixi hostapd[731]: Could not read interface wlp4s0 flags: No such device
Sep 28 14:34:49 apu-nixi hostapd[731]: nl80211 driver initialization failed.
Sep 28 14:34:49 apu-nixi hostapd[731]: wlp4s0: interface state UNINITIALIZED->DISABLED
Sep 28 14:34:49 apu-nixi hostapd[731]: wlp4s0: AP-DISABLED
Sep 28 14:34:49 apu-nixi hostapd[731]: hostapd_free_hapd_data: Interface wlp4s0 wasn't started
Sep 28 14:34:49 apu-nixi systemd[1]: hostapd.service: Main process exited, code=exited, status=1/FAILURE
Sep 28 14:34:49 apu-nixi systemd[1]: hostapd.service: Failed with result 'exit-code'.
Sep 28 14:34:49 apu-nixi systemd[1]: hostapd.service: Service hold-off time over, scheduling restart.
Sep 28 14:34:49 apu-nixi systemd[1]: hostapd.service: Scheduled restart job, restart counter is at 1.
Sep 28 14:34:49 apu-nixi systemd[1]: Stopped hostapd wireless AP.
Sep 28 14:34:49 apu-nixi systemd[1]: Started hostapd wireless AP.
Sep 28 14:34:49 apu-nixi hostapd[784]: Configuration file: /nix/store/n44xdhcw27a4g5lyvkw292bpfbncayzd-hostapd.conf
Sep 28 14:34:49 apu-nixi hostapd[784]: Could not read interface wlp4s0 flags: No such device
Sep 28 14:34:49 apu-nixi hostapd[784]: nl80211: Driver does not support authentication/association or connect commands
Sep 28 14:34:49 apu-nixi hostapd[784]: nl80211: deinit ifname=wlp4s0 disabled_11b_rates=0
Sep 28 14:34:49 apu-nixi hostapd[784]: Could not read interface wlp4s0 flags: No such device
Sep 28 14:34:49 apu-nixi hostapd[784]: nl80211 driver initialization failed.
Sep 28 14:34:49 apu-nixi hostapd[784]: wlp4s0: interface state UNINITIALIZED->DISABLED
Sep 28 14:34:49 apu-nixi hostapd[784]: wlp4s0: AP-DISABLED
Sep 28 14:34:49 apu-nixi hostapd[784]: hostapd_free_hapd_data: Interface wlp4s0 wasn't started
Sep 28 14:34:54 apu-nixi systemd[1]: hostapd.service: Main process exited, code=exited, status=1/FAILURE
Sep 28 14:34:54 apu-nixi systemd[1]: hostapd.service: Failed with result 'exit-code'.
Sep 28 14:34:55 apu-nixi systemd[1]: hostapd.service: Service hold-off time over, scheduling restart.
Sep 28 14:34:55 apu-nixi systemd[1]: hostapd.service: Scheduled restart job, restart counter is at 2.
Sep 28 14:34:55 apu-nixi systemd[1]: Stopped hostapd wireless AP.
Sep 28 14:34:55 apu-nixi systemd[1]: Started hostapd wireless AP.
Sep 28 14:34:55 apu-nixi hostapd[816]: Configuration file: /nix/store/n44xdhcw27a4g5lyvkw292bpfbncayzd-hostapd.conf
Sep 28 14:34:57 apu-nixi hostapd[816]: Using interface wlp4s0 with hwaddr 04:f0:21:1b:60:cb and ssid "flux"
Sep 28 14:34:57 apu-nixi hostapd[816]: random: Only 8/20 bytes of strong random data available from /dev/random
Sep 28 14:34:57 apu-nixi hostapd[816]: random: Not enough entropy pool available for secure operations
Sep 28 14:34:57 apu-nixi hostapd[816]: WPA: Not enough entropy in random pool for secure operations - update keys later when the first station connects
Sep 28 14:34:57 apu-nixi hostapd[816]: wlp4s0: interface state UNINITIALIZED->ENABLED
Sep 28 14:34:57 apu-nixi hostapd[816]: wlp4s0: AP-ENABLED
Sep 28 14:35:06 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:35:06 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:35:06 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:35:06 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:35:06 apu-nixi hostapd[816]: random: Cannot read from /dev/random: Resource temporarily unavailable
Sep 28 14:35:06 apu-nixi hostapd[816]: random: Only 8/20 bytes of strong random data available from /dev/random
Sep 28 14:35:06 apu-nixi hostapd[816]: random: Not enough entropy pool available for secure operations
Sep 28 14:35:06 apu-nixi hostapd[816]: WPA: Not enough entropy in random pool to proceed - reject first 4-way handshake
Sep 28 14:35:11 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: deauthenticated due to local deauth request
Sep 28 14:35:11 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: deauthenticated due to local deauth request
Sep 28 14:35:21 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:35:21 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:35:21 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:35:21 apu-nixi hostapd[816]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:35:21 apu-nixi hostapd[816]: random: Cannot read from /dev/random: Resource temporarily unavailable
Sep 28 14:35:21 apu-nixi hostapd[816]: random: Only 8/20 bytes of strong random data available from /dev/random
```

then it works

# with our patches combined

```
-        wantedBy = [ "network.target" ];
￼
-￼          after = [ "${cfg.interface}-cfg.service" "nat.service" "bind.service" "dhcpd.service" "sys-subsystem-net-devices-${cfg.interface}.device" ];
+         after = [ "sys-subsystem-net-devices-${cfg.interface}.device" ];
￼+         requiredBy = [ "network-link-${cfg.interface}.service" ];
```

boot log:

```
[  OK  ] Started Create Volatile Files and Directories.
[  OK  ] Found device I210 Gigabit Network Connection.
[  OK  ] Started Cron Daemon.
         Starting Address configuration of enp1s0...
         Starting Link configuration of enp1s0...
[  OK  ] Started Kernel Auditing.
[  OK  ] Started NTP Daemon.
[  OK  ] Reached target System Time Synchronized.
[  OK  ] Started Address configuration of enp1s0.
[  OK  ] Started Link configuration of enp1s0.
[  OK  ] Started Name Service Cache Daemon.
[  OK  ] Reached target User and Group Name Lookups.
         Starting Login Service...
[  OK  ] Reached target Host and Network Name Lookups.
[  OK  ] Started D-Bus System Message Bus.
[  OK  ] Found device QCA986x/988x 802.11ac Wireless Network Adapter.
[  OK  ] Started Login Service.
         Starting Load/Save RF Kill Switch Status...
         Starting Link configuration of wlp4s0...
         Starting Address configuration of wlp4s0...
[  OK  ] Started hostapd wireless AP.
[  OK  ] Started Load/Save RF Kill Switch Status.
[  OK  ] Started Address configuration of wlp4s0.
[  OK  ] Started Link configuration of wlp4s0.
         Starting Bridge Interface br0...
[  OK  ] Reached target All Network Interfaces (deprecated).
[  OK  ] Started Bridge Interface br0.
         Starting Networking Setup...

```

journalctl -u hostapd

```
-- Reboot --
Sep 28 14:39:43 apu-nixi systemd[1]: Started hostapd wireless AP.
Sep 28 14:39:43 apu-nixi hostapd[798]: Configuration file: /nix/store/n44xdhcw27a4g5lyvkw292bpfbncayzd-hostapd.conf
Sep 28 14:39:46 apu-nixi hostapd[798]: Using interface wlp4s0 with hwaddr 04:f0:21:1b:60:cb and ssid "flux"
Sep 28 14:39:46 apu-nixi hostapd[798]: random: Only 6/20 bytes of strong random data available from /dev/random
Sep 28 14:39:46 apu-nixi hostapd[798]: random: Not enough entropy pool available for secure operations
Sep 28 14:39:46 apu-nixi hostapd[798]: WPA: Not enough entropy in random pool for secure operations - update keys later when the first station connects
Sep 28 14:39:46 apu-nixi hostapd[798]: wlp4s0: interface state UNINITIALIZED->ENABLED
Sep 28 14:39:46 apu-nixi hostapd[798]: wlp4s0: AP-ENABLED
Sep 28 14:39:54 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:39:54 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:39:54 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:39:54 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:39:54 apu-nixi hostapd[798]: random: Cannot read from /dev/random: Resource temporarily unavailable
Sep 28 14:39:54 apu-nixi hostapd[798]: random: Only 6/20 bytes of strong random data available from /dev/random
Sep 28 14:39:54 apu-nixi hostapd[798]: random: Not enough entropy pool available for secure operations
Sep 28 14:39:54 apu-nixi hostapd[798]: WPA: Not enough entropy in random pool to proceed - reject first 4-way handshake
Sep 28 14:39:59 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: deauthenticated due to local deauth request
Sep 28 14:39:59 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: deauthenticated due to local deauth request
Sep 28 14:40:07 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:40:07 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:40:07 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:40:07 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:40:07 apu-nixi hostapd[798]: random: Cannot read from /dev/random: Resource temporarily unavailable
Sep 28 14:40:07 apu-nixi hostapd[798]: random: Only 6/20 bytes of strong random data available from /dev/random
Sep 28 14:40:07 apu-nixi hostapd[798]: random: Not enough entropy pool available for secure operations
Sep 28 14:40:07 apu-nixi hostapd[798]: WPA: Not enough entropy in random pool to proceed - reject first 4-way handshake
Sep 28 14:40:12 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: deauthenticated due to local deauth request
Sep 28 14:40:12 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: deauthenticated due to local deauth request
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: authenticated
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 IEEE 802.11: associated (aid 1)
Sep 28 14:40:32 apu-nixi hostapd[798]: random: Cannot read from /dev/random: Resource temporarily unavailable
Sep 28 14:40:32 apu-nixi hostapd[798]: random: Only 12/20 bytes of strong random data available from /dev/random
Sep 28 14:40:32 apu-nixi hostapd[798]: random: Allow operation to proceed based on internal entropy
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: AP-STA-CONNECTED 3c:a9:f4:18:fe:08
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 RADIUS: starting accounting session 4D390B8406A0049D
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 WPA: pairwise key handshake completed (WPA)
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 RADIUS: starting accounting session 4D390B8406A0049D
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 WPA: pairwise key handshake completed (WPA)
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 WPA: group key handshake completed (WPA)
Sep 28 14:40:32 apu-nixi hostapd[798]: wlp4s0: STA 3c:a9:f4:18:fe:08 WPA: group key handshake completed (WPA)

```
