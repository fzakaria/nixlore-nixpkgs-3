From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME renewals fail due to DNS being unavailable during switch
Date: Wed, 22 Apr 2020 17:06:56 +0000
Message-ID: <85794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85794
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I `nixos-rebuild switch`'d on my server with a bunch of ACME certs. It failed due to DNS not being available

**To Reproduce**
```
nixos-rebuild switch
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/vda...
Installing for i386-pc platform.
Installation finished. No error reported.
stopping the following units: acme-arianvp.me.timer, acme-techstock.photos.timer, audit.service, bitwarden_rs.service, grafana.service, kmod-static-nodes.service, network-local-commands.service, network-setup.service, nscd.service, prometheus-node-exporter.service, prometheus.service, systemd-binfmt.service, systemd-machined.service, systemd-modules-load.service, systemd-networkd-wait-online.service, systemd-networkd.service, systemd-nspawn@test1.service, systemd-nspawn@test2.service, systemd-resolved.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, weechat.service
NOT restarting the following changed units: getty@tty1.service, serial-getty@ttyS0.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-tmpfiles-setup.service, systemd-udev-settle.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@0.service, user@0.service
activating the configuration...
setting up /etc...
removing obsolete symlink ‘/etc/pam.d/cups’...
removing obsolete symlink ‘/etc/pam.d/ftp’...
restarting systemd...
reloading user units for root...
setting up tmpfiles
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, sys-kernel-debug.mount
restarting the following units: nginx.service, sshd.service, systemd-journald.service
starting the following units: acme-arianvp.me.timer, acme-techstock.photos.timer, audit.service, bitwarden_rs.service, grafana.service, kmod-static-nodes.service, network-local-commands.service, network-setup.service, nscd.service, prometheus-node-exporter.service, prometheus.service, systemd-binfmt.service, systemd-machined.service, systemd-modules-load.service, systemd-networkd-wait-online.service, systemd-networkd.service, systemd-nspawn@test1.service, systemd-nspawn@test2.service, systemd-resolved.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, weechat.service
warning: the following units failed: acme-arianvp.me.service, acme-techstock.photos.service

● acme-techstock.photos.service - Renew ACME Certificate for techstock.photos
   Loaded: loaded (/nix/store/5jy70nlaasq8kza150ksnmwpagml2cwp-unit-acme-techstock.photos.service/acme-techstock.photos.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2020-04-22 19:04:17 CEST; 1s ago
  Process: 23832 ExecStart=/nix/store/5idg7qnmvh9xiklfwml7d65sdwnxp78i-acme-start (code=exited, status=1/FAILURE)
 Main PID: 23832 (code=exited, status=1/FAILURE)
       IP: 0B in, 0B out
      CPU: 50ms

Apr 22 19:04:17 arianvp.me systemd[1]: Starting Renew ACME Certificate for techstock.photos...
Apr 22 19:04:17 arianvp.me 5idg7qnmvh9xiklfwml7d65sdwnxp78i-acme-start[23832]: 2020/04/22 19:04:17 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: no such host
Apr 22 19:04:17 arianvp.me 5idg7qnmvh9xiklfwml7d65sdwnxp78i-acme-start[23832]: 2020/04/22 19:04:17 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: no such host
Apr 22 19:04:17 arianvp.me systemd[1]: acme-techstock.photos.service: Main process exited, code=exited, status=1/FAILURE
Apr 22 19:04:17 arianvp.me systemd[1]: acme-techstock.photos.service: Failed with result 'exit-code'.
Apr 22 19:04:17 arianvp.me systemd[1]: Failed to start Renew ACME Certificate for techstock.photos.

● acme-arianvp.me.service - Renew ACME Certificate for arianvp.me
   Loaded: loaded (/nix/store/1qsrigif18i8m5nqppjynya3zdkdd3xm-unit-acme-arianvp.me.service/acme-arianvp.me.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2020-04-22 19:04:14 CEST; 4s ago
  Process: 23740 ExecStart=/nix/store/kkbx0l7z1fzsfy1sivygjzplhm93gzsh-acme-start (code=exited, status=1/FAILURE)
 Main PID: 23740 (code=exited, status=1/FAILURE)
       IP: 0B in, 1.3K out
      CPU: 52ms

Apr 22 19:04:14 arianvp.me systemd[1]: Starting Renew ACME Certificate for arianvp.me...
Apr 22 19:04:14 arianvp.me kkbx0l7z1fzsfy1sivygjzplhm93gzsh-acme-start[23740]: 2020/04/22 19:04:14 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: device or resource busy
Apr 22 19:04:14 arianvp.me kkbx0l7z1fzsfy1sivygjzplhm93gzsh-acme-start[23740]: 2020/04/22 19:04:14 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: device or resource busy
Apr 22 19:04:14 arianvp.me systemd[1]: acme-arianvp.me.service: Main process exited, code=exited, status=1/FAILURE
Apr 22 19:04:14 arianvp.me systemd[1]: acme-arianvp.me.service: Failed with result 'exit-code'.
Apr 22 19:04:14 arianvp.me systemd[1]: Failed to start Renew ACME Certificate for arianvp.me.
Apr 22 19:04:14 arianvp.me systemd[1]: acme-arianvp.me.service: Consumed 52ms CPU time, received 0B IP traffic, sent 1.3K IP traffic.

[arian@t490s:~/Projects/nixos-stuff]$ 


```
**Expected behavior**
ACME Certs renew as expected

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85794
