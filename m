From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf.conf: Remove forced NSCD service restart
Date: Thu, 27 Sep 2018 17:26:31 +0000
Message-ID: <42569.c425175940@nixpkgs.nixlore.dev>
In-Reply-To: <42569@nixpkgs.nixlore.dev>
References: <42569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42569#issuecomment-425175940
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flakiness still present.  Very odd, here's some more detail:

I have a user-level systemd timer that essentially does:

```
nmcli connection up vpn
git fetch
nmcli connection down vpn
```

The fetch is pulling from multiple repos all on the same host behind that vpn.  The flakiness manifests in the form of *some* of those repos failing.  But it's _all in the same `git` invocation_!

Anyway, this flakiness was reliably absent when I was running with the full nscd restart in `resolvconf.conf`.  Last night, after applying https://github.com/NixOS/nixpkgs/commit/521465596b178230ec46a3f0ab9026dac7cc58aa, it returned.

Here is some journalctl output from the run on the 26th (successful, with full nscd restart) and the 27th (failed, with nscd invalidate):

```
$ for d in 26 27; do journalctl --since "2018-09-$d 1:29" --until "2018-09-$d 1:35" | egrep 'alpha (kernel|NetworkManager|nm-dispatcher|nscd|sh|systemd|dbus)' | sed 's/Sep .. ..:..:..//' | sed 's/\[[0-9]*\]/[pid]/g' > $d.log; done
$ diff -w -U100 26.log 27.log
--- 26.log      2018-09-27 13:25:01.088972119 -0400
+++ 27.log      2018-09-27 13:25:01.146971937 -0400
@@ -1,103 +1,111 @@
  alpha systemd[pid]: Starting Fetch git.-redacted-.com...
- alpha sh[pid]: Connection successfully activated (D-Bus active path: /org/freedesktop/NetworkManager/ActiveConnection/15)
+ alpha kernel: tun: Universal TUN/TAP device driver, 1.6
+ alpha sh[pid]: Connection successfully activated (D-Bus active path: /org/freedesktop/NetworkManager/ActiveConnection/3)
  alpha NetworkManager[pid]: vpnc: can't open pidfile /nix/store/7f8k82k8ajn7z7y2lzlg9y75lqwdd9gg-NetworkManager-vpnc-gnome-1.2.6/var/run/NetworkManager/nm-vpnc-6f82b0c6-cee4-4390-aab1-d83180f1081e.pid for writing
- alpha nscd[pid]: 27695 monitored file `/etc/resolv.conf` was written to
- alpha systemd[pid]: Stopping Name Service Cache Daemon...
- alpha systemd[pid]: Stopped Name Service Cache Daemon.
- alpha systemd[pid]: Starting Name Service Cache Daemon...
- alpha dbus-daemon[pid]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.5' (uid=0 pid=1230 comm="/nix/store/hljilsl7g70nw9l91569ga57vrcq5awh-networ")
+ alpha nscd[pid]: 1243 monitored file `/etc/resolv.conf` was written to
+ alpha nscd[pid]: 1243 monitoring file `/etc/resolv.conf` (5)
+ alpha nscd[pid]: 1243 monitoring directory `/etc` (2)
+ alpha dbus-daemon[pid]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.5' (uid=0 pid=1223 comm="/nix/store/hljilsl7g70nw9l91569ga57vrcq5awh-networ")
  alpha systemd[pid]: Starting Network Manager Script Dispatcher Service...
- alpha nscd[pid]: 30440 monitoring file `/etc/passwd` (1)
- alpha nscd[pid]: 30440 monitoring directory `/etc` (2)
- alpha nscd[pid]: 30440 monitoring file `/etc/group` (3)
- alpha nscd[pid]: 30440 monitoring directory `/etc` (2)
- alpha nscd[pid]: 30440 monitoring file `/etc/hosts` (4)
- alpha nscd[pid]: 30440 monitoring directory `/etc` (2)
- alpha nscd[pid]: 30440 monitoring file `/etc/resolv.conf` (5)
- alpha nscd[pid]: 30440 monitoring directory `/etc` (2)
  alpha dbus-daemon[pid]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
  alpha systemd[pid]: Started Network Manager Script Dispatcher Service.
  alpha nm-dispatcher[pid]: req:1 'vpn-up' [tun0]: new request (1 scripts)
  alpha nm-dispatcher[pid]: req:1 'vpn-up' [tun0]: start running ordered scripts...
  alpha nm-dispatcher[pid]: req:2 'up' [tun0]: new request (1 scripts)
- alpha systemd[pid]: Started Name Service Cache Daemon.
  alpha nm-dispatcher[pid]: req:2 'up' [tun0]: start running ordered scripts...
  alpha sh[pid]: Fetching -redacted-
  alpha sh[pid]: From ssh://git.-redacted-.com/srv/git/code
  alpha sh[pid]:  -redacted git fetch output-
  alpha sh[pid]:  -redacted git fetch output-
  alpha sh[pid]:  -redacted git fetch output-
  alpha sh[pid]:  -redacted git fetch output-
  alpha sh[pid]:  -redacted git fetch output-
+ alpha sh[pid]:  -redacted git fetch output-
+ alpha sh[pid]:  -redacted git fetch output-
  alpha sh[pid]: Auto packing the repository in background for optimum performance.
  alpha sh[pid]: See "git help gc" for manual housekeeping.
  alpha sh[pid]: Fetching -redacted-
- alpha sh[pid]: Auto packing the repository in background for optimum performance.
- alpha sh[pid]: See "git help gc" for manual housekeeping.
+ alpha sh[pid]: ssh: Could not resolve hostname git.-redacted-.com: Name or service not known
+ alpha sh[pid]: fatal: Could not read from remote repository.
+ alpha sh[pid]: Please make sure you have the correct access rights
+ alpha sh[pid]: and the repository exists.
+ alpha sh[pid]: error: Could not fetch authoring-history
  alpha sh[pid]: Fetching -redacted-
- alpha sh[pid]: Auto packing the repository in background for optimum performance.
- alpha sh[pid]: See "git help gc" for manual housekeeping.
+ alpha sh[pid]: ssh: Could not resolve hostname git.-redacted-.com: Name or service not known
+ alpha sh[pid]: fatal: Could not read from remote repository.
+ alpha sh[pid]: Please make sure you have the correct access rights
+ alpha sh[pid]: and the repository exists.
+ alpha sh[pid]: error: Could not fetch buildprocess-history
  alpha sh[pid]: Fetching -redacted-
- alpha sh[pid]: Auto packing the repository in background for optimum performance.
- alpha sh[pid]: See "git help gc" for manual housekeeping.
+ alpha sh[pid]: ssh: Could not resolve hostname git.-redacted-.com: Name or service not known
+ alpha sh[pid]: fatal: Could not read from remote repository.
+ alpha sh[pid]: Please make sure you have the correct access rights
+ alpha sh[pid]: and the repository exists.
+ alpha sh[pid]: error: Could not fetch -redacted--root-history
  alpha sh[pid]: Fetching -redacted-
- alpha sh[pid]: Auto packing the repository in background for optimum performance.
- alpha sh[pid]: See "git help gc" for manual housekeeping.
+ alpha sh[pid]: ssh: Could not resolve hostname git.-redacted-.com: Name or service not known
+ alpha sh[pid]: fatal: Could not read from remote repository.
+ alpha sh[pid]: Please make sure you have the correct access rights
+ alpha sh[pid]: and the repository exists.
+ alpha sh[pid]: error: Could not fetch curriculum-history
  alpha sh[pid]: Fetching -redacted-
- alpha sh[pid]: Auto packing the repository in background for optimum performance.
- alpha sh[pid]: See "git help gc" for manual housekeeping.
+ alpha sh[pid]: ssh: Could not resolve hostname git.-redacted-.com: Name or service not known
+ alpha sh[pid]: fatal: Could not read from remote repository.
+ alpha sh[pid]: Please make sure you have the correct access rights
+ alpha sh[pid]: and the repository exists.
+ alpha sh[pid]: error: Could not fetch lib-history
  alpha sh[pid]: Fetching -redacted-
- alpha sh[pid]: Auto packing the repository in background for optimum performance.
- alpha sh[pid]: See "git help gc" for manual housekeeping.
+ alpha sh[pid]: ssh: Could not resolve hostname git.-redacted-.com: Name or service not known
+ alpha sh[pid]: fatal: Could not read from remote repository.
+ alpha sh[pid]: Please make sure you have the correct access rights
+ alpha sh[pid]: and the repository exists.
+ alpha sh[pid]: error: Could not fetch runtime-history
  alpha sh[pid]: Fetching -redacted-
- alpha sh[pid]: Auto packing the repository in background for optimum performance.
- alpha sh[pid]: See "git help gc" for manual housekeeping.
+ alpha sh[pid]: ssh: Could not resolve hostname git.-redacted-.com: Name or service not known
+ alpha sh[pid]: fatal: Could not read from remote repository.
+ alpha sh[pid]: Please make sure you have the correct access rights
+ alpha sh[pid]: and the repository exists.
+ alpha sh[pid]: error: Could not fetch scripts-history
  alpha sh[pid]: Fetching -redacted-
- alpha sh[pid]: Auto packing the repository in background for optimum performance.
- alpha sh[pid]: See "git help gc" for manual housekeeping.
+ alpha sh[pid]: ssh: Could not resolve hostname git.-redacted-.com: Name or service not known
+ alpha sh[pid]: fatal: Could not read from remote repository.
+ alpha sh[pid]: Please make sure you have the correct access rights
+ alpha sh[pid]: and the repository exists.
+ alpha sh[pid]: error: Could not fetch web-history
  alpha sh[pid]: Fetching -redacted-
  alpha sh[pid]: Auto packing the repository in background for optimum performance.
  alpha sh[pid]: See "git help gc" for manual housekeeping.
  alpha sh[pid]: Fetching -redacted-
  alpha sh[pid]: Auto packing the repository in background for optimum performance.
  alpha sh[pid]: See "git help gc" for manual housekeeping.
  alpha sh[pid]: Fetching -redacted-
  alpha sh[pid]: Auto packing the repository in background for optimum performance.
  alpha sh[pid]: See "git help gc" for manual housekeeping.
  alpha sh[pid]: Fetching -redacted-
  alpha sh[pid]: Auto packing the repository in background for optimum performance.
  alpha sh[pid]: See "git help gc" for manual housekeeping.
  alpha sh[pid]: Fetching -redacted-
  alpha sh[pid]: Auto packing the repository in background for optimum performance.
  alpha sh[pid]: See "git help gc" for manual housekeeping.
  alpha sh[pid]: Auto packing the repository in background for optimum performance.
  alpha sh[pid]: See "git help gc" for manual housekeeping.
- alpha sh[pid]: Connection '-redacted- vpn' successfully deactivated (D-Bus active path: /org/freedesktop/NetworkManager/ActiveConnection/15)
- alpha nscd[pid]: 30440 monitored file `/etc/resolv.conf` was written to
- alpha systemd[pid]: Stopping Name Service Cache Daemon...
- alpha systemd[pid]: Stopped Name Service Cache Daemon.
- alpha systemd[pid]: Starting Name Service Cache Daemon...
+ alpha sh[pid]: Connection '-redacted- vpn' successfully deactivated (D-Bus active path: /org/freedesktop/NetworkManager/ActiveConnection/3)
+ alpha nscd[pid]: 1243 monitored file `/etc/resolv.conf` was written to
+ alpha nscd[pid]: 1243 monitoring file `/etc/resolv.conf` (5)
+ alpha nscd[pid]: 1243 monitoring directory `/etc` (2)
  alpha systemd[pid]: Started Fetch git.-redacted-.com.
- alpha nscd[pid]: 30613 monitoring file `/etc/passwd` (1)
- alpha nscd[pid]: 30613 monitoring directory `/etc` (2)
- alpha nscd[pid]: 30613 monitoring file `/etc/group` (3)
- alpha nscd[pid]: 30613 monitoring directory `/etc` (2)
- alpha nscd[pid]: 30613 monitoring file `/etc/hosts` (4)
- alpha nscd[pid]: 30613 monitoring directory `/etc` (2)
- alpha nscd[pid]: 30613 monitoring file `/etc/resolv.conf` (5)
- alpha nscd[pid]: 30613 monitoring directory `/etc` (2)
- alpha dbus-daemon[pid]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.5' (uid=0 pid=1230 comm="/nix/store/hljilsl7g70nw9l91569ga57vrcq5awh-networ")
- alpha systemd[pid]: Starting Network Manager Script Dispatcher Service...
+ alpha dbus-daemon[pid]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.5' (uid=0 pid=1223 comm="/nix/store/hljilsl7g70nw9l91569ga57vrcq5awh-networ")
  alpha NetworkManager[pid]: vpnc: select: Interrupted system call
  alpha NetworkManager[pid]: vpnc: terminated by signal: 15
+ alpha systemd[pid]: Starting Network Manager Script Dispatcher Service...
  alpha dbus-daemon[pid]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
  alpha systemd[pid]: Started Network Manager Script Dispatcher Service.
  alpha nm-dispatcher[pid]: req:1 'vpn-down' [tun0]: new request (1 scripts)
  alpha nm-dispatcher[pid]: req:1 'vpn-down' [tun0]: start running ordered scripts...
- alpha systemd[pid]: Started Name Service Cache Daemon.
+ alpha NetworkManager[pid]: VPNC started in foreground...
  alpha nm-dispatcher[pid]: req:2 'down' [tun0]: new request (1 scripts)
  alpha nm-dispatcher[pid]: req:2 'down' [tun0]: start running ordered scripts...
- alpha NetworkManager[pid]: VPNC started in foreground...
- alpha dbus-daemon[pid]: [session uid=1002 pid=649] Activating service name='org.kde.kwalletd5' requested by ':1.6' (uid=1002 pid=725 comm="kded5 [kdeinit5]                                  ")
- alpha dbus-daemon[pid]: [session uid=1002 pid=649] Failed to activate service 'org.kde.kwalletd5': timed out (service_start_timeout=120000ms)
- alpha dbus-daemon[pid]: [session uid=1002 pid=649] Activating service name='org.kde.kwalletd5' requested by ':1.6' (uid=1002 pid=725 comm="kded5 [kdeinit5]                                  ")
+ alpha dbus-daemon[pid]: [session uid=1000 pid=2137] Activating service name='org.kde.kwalletd5' requested by ':1.6' (uid=1000 pid=2215 comm="kded5 [kdeinit5]                                  ")
+ alpha dbus-daemon[pid]: [session uid=1000 pid=2137] Successfully activated service 'org.kde.kwalletd5'
+ alpha dbus-daemon[pid]: [session uid=1000 pid=2137] Activating service name='org.kde.kwalletd' requested by ':1.27' (uid=1000 pid=4278 comm="/nix/store/d49nah2sa12mkd9nkrjll9khrmf0d4k8-kwalle")
+ alpha dbus-daemon[pid]: [session uid=1000 pid=2137] Activated service 'org.kde.kwalletd' failed: Failed to execute program org.kde.kwalletd: No such file or directory
```
