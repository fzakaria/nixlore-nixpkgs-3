From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Sun, 19 Feb 2017 09:31:50 +0000
Message-ID: <22948.c280907043@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-280907043
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried again using today's `master` branch at b322271dd653b477fd400a269d6e7ba6c9afb91a, but it makes no difference:

~~~
Feb 19 10:28:38 latitude container foo[3214]: Spawning container foo on /var/lib/containers/foo.
Feb 19 10:28:38 latitude container foo[3214]: Press ^] three times within 1s to kill container.
Feb 19 10:28:38 latitude container foo[3214]: /etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezone.
Feb 19 10:28:38 latitude container foo[3214]: <<< NixOS Stage 2 >>>
Feb 19 10:28:38 latitude container foo[3214]: tee: /proc/self/fd/10: No such device or address
Feb 19 10:28:39 latitude container foo[3214]: starting systemd...
Feb 19 10:28:39 latitude container foo[3214]: systemd 232 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR -SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD -IDN)
Feb 19 10:28:39 latitude container foo[3214]: Detected virtualization systemd-nspawn.
Feb 19 10:28:39 latitude container foo[3214]: Detected architecture x86-64.
Feb 19 10:28:39 latitude container foo[3214]: [1B blob data]
Feb 19 10:28:39 latitude container foo[3214]: Welcome to NixOS 17.03pre101267.a9584c9 (Gorilla)!
Feb 19 10:28:39 latitude container foo[3214]: [1B blob data]
Feb 19 10:28:39 latitude container foo[3214]: Set hostname to <latitude>.
Feb 19 10:28:39 latitude container foo[3214]: Initializing machine ID from container UUID.
Feb 19 10:28:39 latitude container foo[3214]: Failed to install release agent, ignoring: No such file or directory
Feb 19 10:28:39 latitude container foo[3214]: console-getty.service: Cannot add dependency job, ignoring: Unit console-getty.service is masked.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Created slice User and Session Slice.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Listening on udev Kernel Socket.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Reached target Swap.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Listening on /dev/initctl Compatibility Named Pipe.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started Dispatch Password Requests to Console Directory Watch.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started Forward Password Requests to Wall Directory Watch.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Listening on Journal Socket (/dev/log).
Feb 19 10:28:39 latitude container foo[3214]: [UNSUPP] Starting of proc-sys-fs-binfmt_misc.automount not supported.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Listening on Journal Socket.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Reached target Paths.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Reached target Remote File Systems.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Listening on udev Control Socket.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Created slice System Slice.
Feb 19 10:28:39 latitude container foo[3214]:          Starting udev Coldplug all Devices...
Feb 19 10:28:39 latitude container foo[3214]:          Starting Journal Service...
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Reached target Slices.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Created slice system-getty.slice.
Feb 19 10:28:39 latitude container foo[3214]:          Mounting Huge Pages File System...
Feb 19 10:28:39 latitude container foo[3214]:          Starting Firewall...
Feb 19 10:28:39 latitude container foo[3214]:          Mounting POSIX Message Queue File System...
Feb 19 10:28:39 latitude container foo[3214]:          Starting udev Kernel Device Manager...
Feb 19 10:28:39 latitude container foo[3214]:          Starting Apply Kernel Variables...
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Reached target Local File Systems (Pre).
Feb 19 10:28:39 latitude container foo[3214]:          Starting Update UTMP about System Boot/Shutdown...
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started Update UTMP about System Boot/Shutdown.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started Apply Kernel Variables.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Mounted Huge Pages File System.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Mounted POSIX Message Queue File System.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started Journal Service.
Feb 19 10:28:39 latitude container foo[3214]:          Starting Flush Journal to Persistent Storage...
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started udev Kernel Device Manager.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started Flush Journal to Persistent Storage.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started udev Coldplug all Devices.
Feb 19 10:28:39 latitude container foo[3214]:          Starting udev Wait for Complete Device Initialization...
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started udev Wait for Complete Device Initialization.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started Firewall.
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Reached target Network (Pre).
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Reached target All Network Interfaces (deprecated).
Feb 19 10:28:39 latitude container foo[3214]:          Starting Networking Setup...
Feb 19 10:28:39 latitude container foo[3214]: [  OK  ] Started Networking Setup.
Feb 19 10:28:56 latitude container foo[3214]: [2.0K blob data]
Feb 19 10:29:08 latitude container foo[3214]: [2.0K blob data]
Feb 19 10:29:20 latitude container foo[3214]: [2.0K blob data]
Feb 19 10:29:32 latitude container foo[3214]: [2.0K blob data]
Feb 19 10:29:44 latitude container foo[3214]: [2.0K blob data]
Feb 19 10:29:56 latitude container foo[3214]: [2.0K blob data]
Feb 19 10:30:08 latitude container foo[3214]: [2.0K blob data]
Feb 19 10:30:09 latitude container foo[3214]: [185B blob data]
Feb 19 10:30:09 latitude container foo[3214]: [ TIME ] Timed out waiting for device sys-subsystem-net-devices-wlp2s0.device.
Feb 19 10:30:09 latitude container foo[3214]: [DEPEND] Dependency failed for WPA Supplicant.
Feb 19 10:30:09 latitude container foo[3214]: [ TIME ] Timed out waiting for device dev-disk-by\x2dlabel-boot.device.
Feb 19 10:30:09 latitude container foo[3214]: [DEPEND] Dependency failed for /boot.
Feb 19 10:30:09 latitude container foo[3214]: [DEPEND] Dependency failed for Local File Systems.
Feb 19 10:30:09 latitude container foo[3214]:          Starting Create Volatile Files and Directories...
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Reached target Host and Network Name Lookups.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Reached target Login Prompts.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Reached target Timers.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Reached target Sockets.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Started Emergency Shell.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Reached target Emergency Mode.
Feb 19 10:30:09 latitude container foo[3214]:          Starting Rebuild Journal Catalog...
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Reached target User and Group Name Lookups.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Reached target Network.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Started Rebuild Journal Catalog.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Started Create Volatile Files and Directories.
Feb 19 10:30:09 latitude container foo[3214]: [  OK  ] Reached target System Time Synchronized.
Feb 19 10:30:09 latitude container foo[3214]: You are in emergency mode. After logging in, type "journalctl -xb" to view
Feb 19 10:30:09 latitude container foo[3214]: system logs, "systemctl reboot" to reboot, "systemctl default" or ^D to
Feb 19 10:30:09 latitude container foo[3214]: try again to boot into default mode.
Feb 19 10:30:09 latitude container foo[3214]: [1B blob data]
Feb 19 10:30:09 latitude container foo[3214]: Cannot open access to console, the root account is locked.
Feb 19 10:30:09 latitude container foo[3214]: See sulogin(8) man page for more details.
Feb 19 10:30:09 latitude container foo[3214]: [1B blob data]
Feb 19 10:30:09 latitude container foo[3214]: Press Enter to continue.
~~~~
