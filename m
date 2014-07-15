From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Repeating bootup and shutdown errors in journald
Date: Tue, 15 Jul 2014 04:26:02 +0000
Message-ID: <3280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3280
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everytime I bootup a Nixos VM and shut it down, I'm seeing these 4 errors in my journald.

`sudo journalctl -b -1 -p err`

```
Jul 14 04:04:17 matrix-node kernel: tsc: Fast TSC calibration failed
Jul 14 04:04:18 matrix-node kernel: piix4_smbus 0000:00:07.0: SMBus base address uninitialized - upgrade BIOS or use force_addr=0xaddr
Jul 14 08:27:57 matrix-node systemd-logind[1339]: Failed to abandon session scope: Connection reset by peer
Jul 14 08:27:57 matrix-node systemd[1]: Failed unmounting /nix/store.
```

The first 2 are during bootup, the last 2 are during shutdown.

Now apparently TSC failing at the startup is not a problem, but I would like to know how this error can be removed from the messages.

smbus doesn't exist on virtual machines, so perhaps one could disable loading this kernel module if it detects its inside a virtual machine

systemd-logind error - I have no idea why this keeps happening

unmounting -  I don't know why it cannot unmount /nix/store, when it can easily unmount all the other directories.

Here's the context for unmounting (reversed - top most recent):

```
Jul 14 08:27:57 matrix-node systemd[1]: Reached target Shutdown.
Jul 14 08:27:57 matrix-node systemd[1]: Starting Shutdown.
Jul 14 08:27:57 matrix-node systemd[1]: Stopped Remount Root and Kernel File Systems.
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Remount Root and Kernel File Systems...
Jul 14 08:27:57 matrix-node systemd[1]: Stopped target Local File Systems (Pre).
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Local File Systems (Pre).
Jul 14 08:27:57 matrix-node systemd[1]: Reached target Unmount All Filesystems.
Jul 14 08:27:57 matrix-node systemd[1]: Starting Unmount All Filesystems.
Jul 14 08:27:57 matrix-node systemd[1]: Stopped Update UTMP about System Boot/Shutdown.
Jul 14 08:27:57 matrix-node systemd[1]: Stopped Load/Save Random Seed.
Jul 14 08:27:57 matrix-node systemd[1]: Failed unmounting /nix/store.
Jul 14 08:27:57 matrix-node systemd[1]: nix-store.mount mount process exited, code=exited status=32
Jul 14 08:27:57 matrix-node systemd[1]: Stopped Setup Virtual Console.
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Setup Virtual Console...
Jul 14 08:27:57 matrix-node systemd[1]: Stopped Load Kernel Modules.
Jul 14 08:27:57 matrix-node umount[8921]: use the device is found by lsof(8) or fuser(1).)
Jul 14 08:27:57 matrix-node umount[8921]: (In some cases useful info about processes that
Jul 14 08:27:57 matrix-node umount[8921]: umount: /nix/store: target is busy
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Load Kernel Modules...
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Update UTMP about System Boot/Shutdown...
Jul 14 08:27:57 matrix-node systemd[1]: Stopped Apply Kernel Variables.
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Apply Kernel Variables...
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Load/Save Random Seed...
Jul 14 08:27:57 matrix-node systemd[1]: Stopped target System Initialization.
Jul 14 08:27:57 matrix-node systemd[1]: Stopping System Initialization.
Jul 14 08:27:57 matrix-node systemd[1]: Unmounting /nix/store...
```

Here's the context for the logind (reversed - top most recent):

```
Jul 14 08:27:57 matrix-node dhcpcd[1684]: received signal TERM from PID 1, stopping
Jul 14 08:27:57 matrix-node systemd[8371]: pam_unix(systemd-user:session): session closed for user operator
Jul 14 08:27:57 matrix-node systemd[8370]: Received SIGRTMIN+24 from PID 8814 (kill).
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Firewall...
Jul 14 08:27:57 matrix-node systemd[1]: Stopped target Network.
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Network.
Jul 14 08:27:57 matrix-node systemd[1]: Stopped target Multi-User System.
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Multi-User System.
Jul 14 08:27:57 matrix-node systemd-logind[1339]: Failed to abandon session scope: Connection reset by peer
Jul 14 08:27:57 matrix-node systemd[1]: Stopping D-Bus System Message Bus...
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Mount ZFS Volumes...
Jul 14 08:27:57 matrix-node systemd[1]: Stopping NTP Daemon...
Jul 14 08:27:57 matrix-node ntpd[1746]: ntpd exiting on signal 15
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Virtual Machine and Container Registration Service...
Jul 14 08:27:57 matrix-node systemd[1]: Stopping SSH Daemon (10.0.2.2:61847)...
Jul 14 08:27:57 matrix-node systemd[8370]: Stopped target Sockets.
Jul 14 08:27:57 matrix-node systemd[8370]: Stopping Sockets.
Jul 14 08:27:57 matrix-node systemd[8370]: Stopped target Timers.
Jul 14 08:27:57 matrix-node systemd[8370]: Stopping Timers.
Jul 14 08:27:57 matrix-node systemd[8370]: Stopping Timers.
Jul 14 08:27:57 matrix-node dhcpcd[1684]: received signal TERM from PID 1, stopping
Jul 14 08:27:57 matrix-node systemd[8371]: pam_unix(systemd-user:session): session closed for user operator
Jul 14 08:27:57 matrix-node systemd[8370]: Received SIGRTMIN+24 from PID 8814 (kill).
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Firewall...
Jul 14 08:27:57 matrix-node systemd[1]: Stopped target Network.
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Network.
Jul 14 08:27:57 matrix-node systemd[1]: Stopped target Multi-User System.
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Multi-User System.
Jul 14 08:27:57 matrix-node systemd-logind[1339]: Failed to abandon session scope: Connection reset by peer
Jul 14 08:27:57 matrix-node systemd[1]: Stopping D-Bus System Message Bus...
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Mount ZFS Volumes...
Jul 14 08:27:57 matrix-node systemd[1]: Stopping NTP Daemon...
Jul 14 08:27:57 matrix-node ntpd[1746]: ntpd exiting on signal 15
Jul 14 08:27:57 matrix-node systemd[1]: Stopping Virtual Machine and Container Registration Service...
Jul 14 08:27:57 matrix-node systemd[1]: Stopping SSH Daemon (10.0.2.2:61847)...
```

Context for TSC:

```
Jul 15 02:20:04 matrix-node kernel: tsc: Fast TSC calibration failed
Jul 15 02:20:04 matrix-node kernel: tsc: PIT calibration matches PMTIMER. 2 loops
Jul 15 02:20:04 matrix-node kernel: tsc: Detected 1671.219 MHz processor
Jul 15 02:20:04 matrix-node kernel: Calibrating delay loop (skipped), value calculated using timer frequency.. 3342.43 BogoMIPS (lpj=1671219)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3280
