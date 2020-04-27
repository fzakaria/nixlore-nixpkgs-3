From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System does not power off
Date: Mon, 27 Apr 2020 08:12:23 +0000
Message-ID: <86106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86106
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
For some days now, NixOS stopped powering off my machine after shutdown.

When I command my computer to power off, it seems to shutdown all services, also the monitors are switching off. But it seems the machine it self keeps running, at least all the lights are still shining and the fans are not switched off. I have to press the power button for 4 seconds to completely switch off the machine.

**To Reproduce**
1. Log out of my xmonad session
2. Press Alt-F4
3. Confirm that I want to switch off my system

**Expected behavior**
Machine should become silent, fans and LEDs should be switched off.

**System log**
```
 4月 26 19:39:33 tejo systemd-logind[1094]: System is powering down.
 4月 26 19:39:33 tejo systemd[1]: session-2.scope: Killing process 3138 (gpg-agent) with signal SIGTERM.
 4月 26 19:39:33 tejo systemd[1]: Stopping Session 2 of user matthias.
 4月 26 19:39:33 tejo systemd[1]: Stopping Session c2 of user lightdm.
 4月 26 19:39:33 tejo systemd[1]: Stopped target Bluetooth.
 4月 26 19:39:33 tejo systemd[1]: Stopped target Graphical Interface.
 4月 26 19:39:33 tejo systemd[1]: Stopped target Multi-User System.
 4月 26 19:39:33 tejo systemd[1]: Stopped target Login Prompts.
 4月 26 19:39:33 tejo systemd[1]: Stopped target Containers.
 4月 26 19:39:33 tejo systemd[1]: Stopped target Sound Card.
 4月 26 19:39:33 tejo systemd[1]: Stopped target System Time Synchronized.
 4月 26 19:39:33 tejo systemd[1]: Stopped target Timers.
 4月 26 19:39:33 tejo systemd[1]: systemd-tmpfiles-clean.timer: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Daily Cleanup of Temporary Directories.
 4月 26 19:39:33 tejo systemd[1]: systemd-rfkill.socket: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Closed Load/Save RF Kill Switch Status /dev/rfkill Watch.
 4月 26 19:39:33 tejo systemd[1]: Stopping Accounts Service...
 4月 26 19:39:33 tejo systemd[1]: Stopping Store Sound Card State...
 4月 26 19:39:33 tejo systemd[1]: Stopping Kernel Auditing...
 4月 26 19:39:33 tejo bluetoothd[7708]: Terminating
 4月 26 19:39:33 tejo systemd[1]: Stopping Bluetooth service...
 4月 26 19:39:33 tejo dockerd[7723]: time="2020-04-26T19:39:33.886911632+02:00" level=info msg="Processing signal 'terminated'"
 4月 26 19:39:33 tejo dockerd[7723]: time="2020-04-26T19:39:33.888776277+02:00" level=info msg="Daemon shutdown complete"
 4月 26 19:39:33 tejo systemd[1]: Stopping Cron Daemon...
 4月 26 19:39:33 tejo dockerd[7723]: time="2020-04-26T19:39:33.888826319+02:00" level=info msg="stopping healthcheck following graceful shutdown" module=libcontainerd
 4月 26 19:39:33 tejo dockerd[7723]: time="2020-04-26T19:39:33.888842399+02:00" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=plugins.moby
 4月 26 19:39:33 tejo dockerd[7723]: time="2020-04-26T19:39:33.888850113+02:00" level=info msg="stopping event stream following graceful shutdown" error="context canceled" module=libcontainerd namespace=moby
 4月 26 19:39:33 tejo systemd[1]: Stopping CUPS Remote Printer Discovery...
 4月 26 19:39:33 tejo cupsd[8128]: Scheduler shutting down normally.
 4月 26 19:39:33 tejo cupsd[8128]: Expiring subscriptions...
 4月 26 19:39:33 tejo systemd[1]: Stopping CUPS Scheduler...
 4月 26 19:39:33 tejo cupsd[8128]: Saving subscriptions.conf...
 4月 26 19:39:33 tejo systemd[1]: Stopping X11 Server...
 4月 26 19:39:33 tejo systemd[1]: Stopping Docker Application Container Engine...
 4月 26 19:39:33 tejo bluetoothd[7708]: Stopping SDP server
 4月 26 19:39:33 tejo cupsd[8128]: Saving job.cache...
 4月 26 19:39:33 tejo bluetoothd[7708]: Exit
 4月 26 19:39:33 tejo systemd[1]: Stopping Drone.io Runner...
 4月 26 19:39:33 tejo systemd[1]: Stopping Getty on tty1...
 4月 26 19:39:33 tejo sshd[7384]: Received signal 15; terminating.
 4月 26 19:39:33 tejo systemd[1]: Stopping JACK session...
 4月 26 19:39:33 tejo tor[7807]: Apr 26 19:39:33.000 [notice] Interrupt: exiting cleanly.
 4月 26 19:39:33 tejo systemd[1]: Stopping PCSC-Lite daemon...
 4月 26 19:39:33 tejo systemd[1]: Stopping Authorization Manager...
 4月 26 19:39:33 tejo systemd[1]: Stopping Filtering web proxy...
 4月 26 19:39:33 tejo systemd[1]: Stopping Drone.io Runner...
 4月 26 19:39:33 tejo systemd[1]: Stopping RealtimeKit Scheduling Policy Service...
 4月 26 19:39:33 tejo systemd[1]: Starting Save Hardware Clock...
 4月 26 19:39:33 tejo systemd[1]: Stopping SSH Daemon...
 4月 26 19:39:33 tejo systemd[1]: Stopping Load/Save Random Seed...
 4月 26 19:39:33 tejo systemd[1]: Stopping Tor Daemon...
 4月 26 19:39:33 tejo systemd[1]: Stopping Daemon for power management...
 4月 26 19:39:33 tejo systemd[1]: jack-session.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped JACK session.
 4月 26 19:39:33 tejo systemd[1]: jack-session.service: Consumed 6.726s CPU time, no IP traffic.
 4月 26 19:39:33 tejo systemd[1]: getty@tty1.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Getty on tty1.
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: No rules
 4月 26 19:39:33 tejo systemd[1]: sshd.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped SSH Daemon.
 4月 26 19:39:33 tejo systemd[1]: bluetooth.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Bluetooth service.
 4月 26 19:39:33 tejo systemd[1]: cron.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Cron Daemon.
 4月 26 19:39:33 tejo systemd[1]: privoxy.service: Main process exited, code=exited, status=15/n/a
 4月 26 19:39:33 tejo systemd[1]: privoxy.service: Failed with result 'exit-code'.
 4月 26 19:39:33 tejo systemd[1]: Stopped Filtering web proxy.
 4月 26 19:39:33 tejo systemd[1]: rtkit-daemon.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped RealtimeKit Scheduling Policy Service.
 4月 26 19:39:33 tejo systemd[1]: pcscd.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped PCSC-Lite daemon.
 4月 26 19:39:33 tejo systemd[1]: pcscd.service: Consumed 1.846s CPU time, no IP traffic.
 4月 26 19:39:33 tejo systemd[1]: upower.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Daemon for power management.
 4月 26 19:39:33 tejo systemd[1]: upower.service: Consumed 2.255s CPU time, no IP traffic.
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: enabled 0
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: failure 1
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: pid 0
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: rate_limit 0
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: backlog_limit 64
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: lost 0
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: backlog 0
 4月 26 19:39:33 tejo 1zrgg6cn9a67pigh2f6w7kskz87cyzs4-audit-stop[29037]: backlog_wait_time 60000
 4月 26 19:39:33 tejo systemd[1]: cups.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped CUPS Scheduler.
 4月 26 19:39:33 tejo systemd[1]: cups.service: Consumed 1.148s CPU time, received 126.3K IP traffic, sent 264.3K IP traffic.
 4月 26 19:39:33 tejo systemd[1]: polkit.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Authorization Manager.
 4月 26 19:39:33 tejo systemd[1]: accounts-daemon.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Accounts Service.
 4月 26 19:39:33 tejo systemd[1]: alsa-store.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Store Sound Card State.
 4月 26 19:39:33 tejo systemd[1]: audit.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Kernel Auditing.
 4月 26 19:39:33 tejo systemd[1]: session-2.scope: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Session 2 of user matthias.
 4月 26 19:39:33 tejo systemd[1]: session-2.scope: Consumed 2h 1min 35.174s CPU time, received 2.8G IP traffic, sent 13.9M IP traffic.
 4月 26 19:39:33 tejo systemd[1]: systemd-random-seed.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Load/Save Random Seed.
 4月 26 19:39:33 tejo systemd[1]: tor.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Tor Daemon.
 4月 26 19:39:33 tejo systemd-logind[1094]: Removed session 2.
 4月 26 19:39:33 tejo systemd[1]: Removed slice system-getty.slice.
 4月 26 19:39:33 tejo systemd[1]: Stopped target Host and Network Name Lookups.
 4月 26 19:39:33 tejo systemd[1]: tor-init.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Tor Daemon Init.
 4月 26 19:39:33 tejo systemd[1]: Stopping User Manager for UID 1000...
 4月 26 19:39:33 tejo systemd[1]: cups-browsed.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped CUPS Remote Printer Discovery.
 4月 26 19:39:33 tejo systemd[1]: cups-browsed.service: Consumed 67ms CPU time, received 35.0K IP traffic, sent 11.0K IP traffic.
 4月 26 19:39:33 tejo avahi-daemon[7717]: Got SIGTERM, quitting.
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface veth3946fd2.IPv6 with address fe80::ce5:2cff:feda:f8a8.
 4月 26 19:39:33 tejo systemd[1]: Stopping Avahi mDNS/DNS-SD Stack...
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface veth3946fd2.IPv4 with address 169.254.141.1.
 4月 26 19:39:33 tejo systemd[1]: session-c2.scope: Succeeded.
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface vethc9e0eba.IPv6 with address fe80::4cef:4cff:fe24:af92.
 4月 26 19:39:33 tejo systemd[1]: Stopped Session c2 of user lightdm.
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface vethc9e0eba.IPv4 with address 169.254.201.139.
 4月 26 19:39:33 tejo systemd[1]: Stopping User Manager for UID 78...
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface vboxnet0.IPv4 with address 192.168.56.1.
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface docker0.IPv6 with address fe80::42:6dff:fee4:1e79.
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface docker0.IPv4 with address 172.17.0.1.
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface enp3s0.IPv6 with address 2a02:xxxx:xxxx:xxxx:xxxx:xxxx:xxxx:xxxx.
 4月 26 19:39:33 tejo avahi-daemon[7717]: Leaving mDNS multicast group on interface enp3s0.IPv4 with address 192.168.xxx.xxx.
 4月 26 19:39:33 tejo avahi-daemon[7717]: avahi-daemon 0.7 exiting.
 4月 26 19:39:33 tejo systemd[1]: avahi-daemon.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped Avahi mDNS/DNS-SD Stack.
 4月 26 19:39:33 tejo systemd[1]: avahi-daemon.service: Consumed 417ms CPU time, received 697.8K IP traffic, sent 27.6K IP traffic.
 4月 26 19:39:33 tejo systemd-logind[1094]: Removed session c2.
 4月 26 19:39:33 tejo systemd[28995]: Stopped target Main User Target.
 4月 26 19:39:33 tejo systemd[28995]: Stopped target Basic System.
 4月 26 19:39:33 tejo gpg-agent[3019]: SIGTERM received - shutting down ...
 4月 26 19:39:33 tejo systemd[28995]: Stopped target Paths.
 4月 26 19:39:33 tejo gpg-agent[3019]: scdaemon[3063]: DBG: SIGCONT received - breaking select
 4月 26 19:39:33 tejo gpg-agent[3019]: scdaemon[3063]: SIGTERM received - shutting down ...
 4月 26 19:39:33 tejo gpg-agent[3019]: scdaemon[3063]: pcsc_get_status_change failed: no service (0x8010001d)
 4月 26 19:39:33 tejo gpg-agent[3019]: scdaemon[3063]: DBG: Removal of a card: 0
 4月 26 19:39:33 tejo gpg-agent[3019]: scdaemon[3063]: pcsc_disconnect failed: no service (0x8010001d)
 4月 26 19:39:33 tejo systemd[28995]: Stopped target Sockets.
 4月 26 19:39:33 tejo systemd[1893]: Stopped target Main User Target.
 4月 26 19:39:33 tejo systemd[28995]: Stopped target Timers.
 4月 26 19:39:33 tejo systemd[28995]: gpg-agent-ssh.socket: Succeeded.
 4月 26 19:39:33 tejo systemd[1893]: Stopping GnuPG cryptographic agent and passphrase cache...
 4月 26 19:39:33 tejo systemd[28995]: Closed GnuPG cryptographic agent (ssh-agent emulation).
 4月 26 19:39:33 tejo systemd[28995]: gpg-agent.socket: Succeeded.
 4月 26 19:39:33 tejo systemd[28995]: Closed GnuPG cryptographic agent and passphrase cache.
 4月 26 19:39:33 tejo systemd[28995]: pulseaudio.socket: Succeeded.
 4月 26 19:39:33 tejo systemd[28995]: Closed Sound System.
 4月 26 19:39:33 tejo systemd[28995]: Reached target Shutdown.
 4月 26 19:39:33 tejo systemd[28995]: systemd-exit.service: Succeeded.
 4月 26 19:39:33 tejo systemd[28995]: Started Exit the Session.
 4月 26 19:39:33 tejo systemd[28995]: Reached target Exit the Session.
 4月 26 19:39:33 tejo gpg-agent[3019]: gpg-agent (GnuPG) 2.2.19 已停止
 4月 26 19:39:33 tejo gpg-agent[3019]: scdaemon[3063]: scdaemon (GnuPG) 2.2.19 已停止
 4月 26 19:39:33 tejo systemd[28996]: pam_unix(systemd-user:session): session closed for user lightdm
 4月 26 19:39:33 tejo systemd[1893]: gpg-agent.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: user@78.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1893]: Stopped GnuPG cryptographic agent and passphrase cache.
 4月 26 19:39:33 tejo systemd[1]: Stopped User Manager for UID 78.
 4月 26 19:39:33 tejo systemd[1893]: Stopped target Basic System.
 4月 26 19:39:33 tejo systemd[1893]: Stopped target Paths.
 4月 26 19:39:33 tejo systemd[1893]: Stopped target Sockets.
 4月 26 19:39:33 tejo systemd[1893]: Stopped target Timers.
 4月 26 19:39:33 tejo systemd[1893]: gpg-agent-ssh.socket: Succeeded.
 4月 26 19:39:33 tejo systemd[1893]: Closed GnuPG cryptographic agent (ssh-agent emulation).
 4月 26 19:39:33 tejo systemd[1893]: gpg-agent.socket: Succeeded.
 4月 26 19:39:33 tejo systemd[1893]: Closed GnuPG cryptographic agent and passphrase cache.
 4月 26 19:39:33 tejo systemd[1893]: pulseaudio.socket: Succeeded.
 4月 26 19:39:33 tejo systemd[1893]: Closed Sound System.
 4月 26 19:39:33 tejo systemd[1893]: Reached target Shutdown.
 4月 26 19:39:33 tejo systemd[1893]: systemd-exit.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1893]: Started Exit the Session.
 4月 26 19:39:33 tejo systemd[1893]: Reached target Exit the Session.
 4月 26 19:39:33 tejo systemd[1]: Stopping User Runtime Directory /run/user/78...
 4月 26 19:39:33 tejo systemd[1]: run-user-78.mount: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Unmounted /run/user/78.
 4月 26 19:39:33 tejo systemd[1]: user-runtime-dir@78.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped User Runtime Directory /run/user/78.
 4月 26 19:39:33 tejo systemd[1]: Removed slice user-78.slice.
 4月 26 19:39:33 tejo systemd[1]: user-78.slice: Consumed 1.507s CPU time, no IP traffic.
 4月 26 19:39:33 tejo systemd[1894]: pam_unix(systemd-user:session): session closed for user matthias
 4月 26 19:39:33 tejo systemd[1]: user@1000.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped User Manager for UID 1000.
 4月 26 19:39:33 tejo systemd[1]: user@1000.service: Consumed 6.727s CPU time, no IP traffic.
 4月 26 19:39:33 tejo systemd[1]: Stopping User Runtime Directory /run/user/1000...
 4月 26 19:39:33 tejo systemd[1]: run-user-1000.mount: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Unmounted /run/user/1000.
 4月 26 19:39:33 tejo systemd[1]: user-runtime-dir@1000.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped User Runtime Directory /run/user/1000.
 4月 26 19:39:33 tejo systemd[1]: Removed slice user-1000.slice.
 4月 26 19:39:33 tejo systemd[1]: user-1000.slice: Consumed 2h 1min 41.911s CPU time, received 2.8G IP traffic, sent 13.9M IP traffic.
 4月 26 19:39:33 tejo systemd[1]: Stopping D-Bus System Message Bus...
 4月 26 19:39:33 tejo display-manager[1213]: Failed to get D-Bus connection
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28934 (X) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28951 (X:cs0) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28952 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28953 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28954 (X:disk$2) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28955 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28959 (X:sh3) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28967 (X:disk$0) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28968 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28970 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28971 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28972 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28973 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28976 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28977 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28978 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28980 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: display-manager.service: Killing process 28985 (n/a) with signal SIGKILL.
 4月 26 19:39:33 tejo systemd[1]: dbus.service: Succeeded.
 4月 26 19:39:33 tejo systemd[1]: Stopped D-Bus System Message Bus.
 4月 26 19:39:33 tejo systemd[1]: dbus.service: Consumed 1.074s CPU time, no IP traffic.
 4月 26 19:39:34 tejo systemd[1]: display-manager.service: Failed with result 'exit-code'.
 4月 26 19:39:34 tejo systemd[1]: Stopped X11 Server.
 4月 26 19:39:34 tejo systemd[1]: display-manager.service: Triggering OnFailure= dependencies.
 4月 26 19:39:34 tejo systemd[1]: display-manager.service: Failed to enqueue OnFailure= job, ignoring: Unit plymouth-quit.service not found.
 4月 26 19:39:34 tejo systemd[1]: display-manager.service: Consumed 58.578s CPU time, no IP traffic.
 4月 26 19:39:34 tejo systemd[1]: Stopping Login Service...
 4月 26 19:39:34 tejo systemd[1]: Stopping Permit User Sessions...
 4月 26 19:39:34 tejo systemd[1]: systemd-user-sessions.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped Permit User Sessions.
 4月 26 19:39:34 tejo systemd[1]: Stopped target Remote File Systems.
 4月 26 19:39:34 tejo systemd[1]: systemd-logind.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped Login Service.
 4月 26 19:39:34 tejo systemd[1]: systemd-logind.service: Consumed 1.823s CPU time, no IP traffic.
 4月 26 19:39:34 tejo systemd[1]: Stopped target User and Group Name Lookups.
 4月 26 19:39:34 tejo systemd[1]: Stopping Name Service Cache Daemon...
 4月 26 19:39:34 tejo systemd[1]: nscd.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped Name Service Cache Daemon.
 4月 26 19:39:34 tejo systemd[1]: nscd.service: Consumed 7.690s CPU time, received 267.0K IP traffic, sent 123.2K IP traffic.
 4月 26 19:39:34 tejo systemd[1]: save-hwclock.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Started Save Hardware Clock.
 4月 26 19:39:34 tejo systemd[1]: docker.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped Docker Application Container Engine.
 4月 26 19:39:34 tejo dhcpcd[7702]: received SIGTERM, stopping
 4月 26 19:39:34 tejo systemd[1]: docker.service: Consumed 12.331s CPU time, no IP traffic.
 4月 26 19:39:34 tejo docker[29040]: error during connect: Post "http://%2Fvar%2Frun%2Fdocker.sock/v1.40/containers/pubdronerun/stop": EOF
 4月 26 19:39:34 tejo dhcpcd[7702]: veth3946fd2: removing interface
 4月 26 19:39:34 tejo docker[29038]: error during connect: Post "http://%2Fvar%2Frun%2Fdocker.sock/v1.40/containers/dronerun/stop": EOF
 4月 26 19:39:34 tejo systemd[1]: Stopped target Network is Online.
 4月 26 19:39:34 tejo dhcpcd[7702]: veth3946fd2: deleting address fe80::ce5:2cff:feda:f8a8
 4月 26 19:39:34 tejo systemd[1]: Stopping DHCP Client...
 4月 26 19:39:34 tejo systemd[1]: pubdronerun.service: Control process exited, code=exited, status=1/FAILURE
 4月 26 19:39:34 tejo systemd[1]: dronerun.service: Control process exited, code=exited, status=1/FAILURE
 4月 26 19:39:34 tejo dhcpcd[7702]: veth3946fd2: deleting route to 169.254.0.0/16
 4月 26 19:39:34 tejo docker[29100]: error during connect: Delete "http://%2Fvar%2Frun%2Fdocker.sock/v1.40/containers/dronerun?force=1": EOF
 4月 26 19:39:34 tejo systemd[1]: dronerun.service: Control process exited, code=exited, status=1/FAILURE
 4月 26 19:39:34 tejo systemd[1]: dronerun.service: Failed with result 'exit-code'.
 4月 26 19:39:34 tejo systemd[1]: Stopped Drone.io Runner.
 4月 26 19:39:34 tejo docker[29099]: error during connect: Delete "http://%2Fvar%2Frun%2Fdocker.sock/v1.40/containers/pubdronerun?force=1": EOF
 4月 26 19:39:34 tejo systemd[1]: pubdronerun.service: Control process exited, code=exited, status=1/FAILURE
 4月 26 19:39:34 tejo systemd[1]: pubdronerun.service: Failed with result 'exit-code'.
 4月 26 19:39:34 tejo systemd[1]: Stopped Drone.io Runner.
 4月 26 19:39:34 tejo systemd[1]: Stopped target Network.
 4月 26 19:39:34 tejo systemd[1]: Stopped target All Network Interfaces (deprecated).
 4月 26 19:39:34 tejo systemd[1]: network-link-vboxnet0.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped Link configuration of vboxnet0.
 4月 26 19:39:34 tejo systemd[1]: network-local-commands.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped Extra networking commands..
 4月 26 19:39:34 tejo systemd[1]: network-setup.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped Networking Setup.
 4月 26 19:39:34 tejo systemd[1]: Stopping Address configuration of vboxnet0...
 4月 26 19:39:34 tejo systemd[1]: Stopping VirtualBox vboxnet0 Interface...
 4月 26 19:39:34 tejo q6qgiywmxj1x6ads7cj05b2m3iyydr9n-unit-script-network-addresses-vboxnet0-pre-stop[29130]: /nix/store/q6qgiywmxj1x6ads7cj05b2m3iyydr9n-unit-script-network-addresses-vboxnet0-pre-stop: line 6: /run/nixos/network/routes/vboxnet0: No such file or directory
 4月 26 19:39:34 tejo dhcpcd[7702]: vethc9e0eba: removing interface
 4月 26 19:39:34 tejo dhcpcd[7702]: vethc9e0eba: deleting address fe80::4cef:4cff:fe24:af92
 4月 26 19:39:34 tejo q6qgiywmxj1x6ads7cj05b2m3iyydr9n-unit-script-network-addresses-vboxnet0-pre-stop[29130]: deleting address 192.168.56.1/24... done
 4月 26 19:39:34 tejo systemd[1]: network-addresses-vboxnet0.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped Address configuration of vboxnet0.
 4月 26 19:39:34 tejo systemd[1]: Stopped target Network (Pre).
 4月 26 19:39:34 tejo systemd[1]: resolvconf.service: Succeeded.
 4月 26 19:39:34 tejo systemd[1]: Stopped resolvconf update.
 4月 26 19:39:34 tejo dhcpcd[7702]: vethc9e0eba: deleting route to 169.254.0.0/16
 4月 26 19:39:34 tejo dhcpcd[7702]: enp3s0: removing interface
 4月 26 19:39:34 tejo dhcpcd[7702]: enp3s0: deleting address 2a02:810d:4bbf:e0d3:2efd:a1ff:febe:32a1/64
 4月 26 19:39:34 tejo dhcpcd[7702]: enp3s0: deleting route to 2a02:xxxx:xxxx:xxxx::/64
 4月 26 19:39:34 tejo dhcpcd[7702]: enp3s0: deleting default route via fe80::xxxx:xxxx:xxxx:xxxx
 4月 26 19:39:35 tejo dhcpcd[7702]: enp3s0: deleting address fe80::xxxx:xxxx:xxxx:xxxx
 4月 26 19:39:35 tejo dhcpcd[7702]: enp3s0: deleting route to 192.168.xxx.xxx/24
 4月 26 19:39:35 tejo dhcpcd[7702]: enp3s0: deleting default route via 192.168.xxx.xxx
 4月 26 19:39:35 tejo dhcpcd[7702]: dhcpcd exited
 4月 26 19:39:35 tejo systemd[1]: dhcpcd.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped DHCP Client.
 4月 26 19:39:35 tejo systemd[1]: dhcpcd.service: Consumed 814ms CPU time, received 3.1K IP traffic, sent 5.1K IP traffic.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/11-dm-lvm.rules:40 Invalid value for OPTIONS key, ignoring: 'event_timeout=180'
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/11-dm-lvm.rules:40 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:89 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:226 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:237 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:319 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:367 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:369 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:371 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:540 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:543 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:546 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo systemd-udevd[7787]: /nix/store/4spa5xxr9qdz9pnppsfhyyrw9ninagm6-udev-rules/51-android.rules:549 The line takes no effect, ignoring.
 4月 26 19:39:35 tejo zm7lma35ydf18k17c4w7z72bad6h6yhm-unit-script-vboxnet0-post-stop[29132]: 0%...10%...20%...30%...40%...50%...60%...70%...80%...90%...100%
 4月 26 19:39:35 tejo systemd[1]: vboxnet0.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped VirtualBox vboxnet0 Interface.
 4月 26 19:39:35 tejo systemd[1]: Stopped target Basic System.
 4月 26 19:39:35 tejo systemd[1]: Stopped target Paths.
 4月 26 19:39:35 tejo systemd[1]: systemd-ask-password-console.path: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Dispatch Password Requests to Console Directory Watch.
 4月 26 19:39:35 tejo systemd[1]: systemd-ask-password-wall.path: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Forward Password Requests to Wall Directory Watch.
 4月 26 19:39:35 tejo systemd[1]: Stopped target Slices.
 4月 26 19:39:35 tejo systemd[1]: Removed slice User and Session Slice.
 4月 26 19:39:35 tejo systemd[1]: user.slice: Consumed 2h 1min 43.419s CPU time, received 2.8G IP traffic, sent 13.9M IP traffic.
 4月 26 19:39:35 tejo systemd[1]: Stopped target Sockets.
 4月 26 19:39:35 tejo systemd[1]: avahi-daemon.socket: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Closed Avahi mDNS/DNS-SD Stack Activation Socket.
 4月 26 19:39:35 tejo systemd[1]: cups.socket: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Closed CUPS Scheduler.
 4月 26 19:39:35 tejo systemd[1]: cups.socket: Consumed 455us CPU time, received 3.7K IP traffic, sent 13.6K IP traffic.
 4月 26 19:39:35 tejo systemd[1]: dbus.socket: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Closed D-Bus System Message Bus Socket.
 4月 26 19:39:35 tejo systemd[1]: docker.socket: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Closed Docker Socket for the API.
 4月 26 19:39:35 tejo systemd[1]: nix-daemon.socket: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Closed Nix Daemon Socket.
 4月 26 19:39:35 tejo systemd[1]: pcscd.socket: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Closed PCSC-Lite Socket.
 4月 26 19:39:35 tejo systemd[1]: Stopped target System Initialization.
 4月 26 19:39:35 tejo rngd[7771]: [rdrand]: Shutting down
 4月 26 19:39:35 tejo rngd[7771]: [jitter]: Shutting down
 4月 26 19:39:35 tejo rngd[7771]: [jitter]: Closing thread 0
 4月 26 19:39:35 tejo systemd[1]: Stopping Hardware RNG Entropy Gatherer Daemon...
 4月 26 19:39:35 tejo systemd[1]: systemd-binfmt.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Set Up Additional Binary Formats.
 4月 26 19:39:35 tejo systemd[1]: systemd-sysctl.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Apply Kernel Variables.
 4月 26 19:39:35 tejo systemd[1]: systemd-modules-load.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Load Kernel Modules.
 4月 26 19:39:35 tejo systemd[1]: Stopping Network Time Synchronization...
 4月 26 19:39:35 tejo systemd[1]: Stopping Update UTMP about System Boot/Shutdown...
 4月 26 19:39:35 tejo rngd[7771]: [jitter]: Closing thread 1
 4月 26 19:39:35 tejo rngd[7771]: [jitter]: Closing thread 2
 4月 26 19:39:35 tejo rngd[7771]: [jitter]: Closing thread 3
 4月 26 19:39:35 tejo rngd[7771]: [pkcs11]: Shutting down
 4月 26 19:39:35 tejo systemd[1]: rngd.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Hardware RNG Entropy Gatherer Daemon.
 4月 26 19:39:35 tejo systemd[1]: rngd.service: Consumed 16.546s CPU time, no IP traffic.
 4月 26 19:39:35 tejo systemd[1]: systemd-timesyncd.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Network Time Synchronization.
 4月 26 19:39:35 tejo systemd[1]: systemd-timesyncd.service: Consumed 499ms CPU time, received 576B IP traffic, sent 576B IP traffic.
 4月 26 19:39:35 tejo systemd[1]: systemd-update-utmp.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Update UTMP about System Boot/Shutdown.
 4月 26 19:39:35 tejo systemd[1]: systemd-tmpfiles-setup.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Create Volatile Files and Directories.
 4月 26 19:39:35 tejo systemd[1]: Stopped target Local File Systems.
 4月 26 19:39:35 tejo systemd[1]: Unmounting /boot...
 4月 26 19:39:35 tejo systemd[1]: Unmounting /home...
 4月 26 19:39:35 tejo systemd[1]: Unmounting /mnt/storage...
 4月 26 19:39:35 tejo systemd[1]: Unmounting /run/docker/netns/2b539603d7a2...
 4月 26 19:39:35 tejo systemd[1]: Unmounting /run/docker/netns/cd31b1c8f89d...
 4月 26 19:39:35 tejo systemd[1]: Unmounting /run/keys...
 4月 26 19:39:35 tejo systemd[1]: Unmounting /run/wrappers...
 4月 26 19:39:35 tejo systemd[1]: Unmounting /var/lib/docker/overlay2/15d76da13d5de15e110bddacbd4ddeaeea28398697bf09a4153eaecae87af3ce/merged...
 4月 26 19:39:35 tejo systemd[1]: Unmounting /var/lib/docker/overlay2/6a3041fee189a98f7670a58d4c35d28f45b45bc57507a5d9f178d270a56da25d/merged...
 4月 26 19:39:35 tejo kernel: XFS (dm-4): Unmounting Filesystem
 4月 26 19:39:35 tejo systemd[1]: run-docker-netns-2b539603d7a2.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /run/docker/netns/2b539603d7a2.
 4月 26 19:39:35 tejo systemd[1]: run-docker-netns-cd31b1c8f89d.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /run/docker/netns/cd31b1c8f89d.
 4月 26 19:39:35 tejo systemd[1]: run-keys.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /run/keys.
 4月 26 19:39:35 tejo systemd[1]: run-wrappers.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /run/wrappers.
 4月 26 19:39:35 tejo systemd[1]: var-lib-docker-overlay2-15d76da13d5de15e110bddacbd4ddeaeea28398697bf09a4153eaecae87af3ce-merged.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /var/lib/docker/overlay2/15d76da13d5de15e110bddacbd4ddeaeea28398697bf09a4153eaecae87af3ce/merged.
 4月 26 19:39:35 tejo systemd[1]: var-lib-docker-overlay2-6a3041fee189a98f7670a58d4c35d28f45b45bc57507a5d9f178d270a56da25d-merged.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /var/lib/docker/overlay2/6a3041fee189a98f7670a58d4c35d28f45b45bc57507a5d9f178d270a56da25d/merged.
 4月 26 19:39:35 tejo systemd[1]: Stopped target Swap.
 4月 26 19:39:35 tejo kernel: XFS (dm-3): Unmounting Filesystem
 4月 26 19:39:35 tejo systemd[1]: boot.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /boot.
 4月 26 19:39:35 tejo systemd[1]: systemd-fsck@dev-disk-by\x2duuid-xxxx\x2dxxxx.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped File System Check on /dev/disk/by-uuid/xxxx-xxxx.
 4月 26 19:39:35 tejo systemd[1]: mnt-storage.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /mnt/storage.
 4月 26 19:39:35 tejo systemd[1]: home.mount: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Unmounted /home.
 4月 26 19:39:35 tejo systemd[1]: Reached target Unmount All Filesystems.
 4月 26 19:39:35 tejo systemd[1]: systemd-fsck@dev-disk-by\x2duuid-xxxxxxxx\x2dxxxx\x2dxxxx\x2dxxxx\x2dxxxxxxxxxxxx.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped File System Check on /dev/disk/by-uuid/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx.
 4月 26 19:39:35 tejo systemd[1]: Removed slice system-systemd\x2dfsck.slice.
 4月 26 19:39:35 tejo systemd[1]: Stopped target Local File Systems (Pre).
 4月 26 19:39:35 tejo systemd[1]: systemd-remount-fs.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Remount Root and Kernel File Systems.
 4月 26 19:39:35 tejo systemd[1]: systemd-tmpfiles-setup-dev.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Stopped Create Static Device Nodes in /dev.
 4月 26 19:39:35 tejo systemd[1]: Reached target Shutdown.
 4月 26 19:39:35 tejo systemd[1]: Reached target Final Step.
 4月 26 19:39:35 tejo systemd[1]: systemd-poweroff.service: Succeeded.
 4月 26 19:39:35 tejo systemd[1]: Started Power-Off.
 4月 26 19:39:35 tejo systemd[1]: Reached target Power-Off.
 4月 26 19:39:35 tejo systemd[1]: Shutting down.
 4月 26 19:39:35 tejo kernel: printk: systemd-shutdow: 14 output lines suppressed due to ratelimiting
 4月 26 19:39:35 tejo systemd-shutdown[1]: Syncing filesystems and block devices.
 4月 26 19:39:35 tejo systemd-shutdown[1]: Sending SIGTERM to remaining processes...
 4月 26 19:39:35 tejo systemd-journald[7582]: Journal stopped
```

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1574.4b6bfecc0bd (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1574.4b6bfecc0bd, unstable-20.09pre222244.22a3bf9fb9e"`
 - channels(matthias): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute:
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86106
