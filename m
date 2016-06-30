From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avahi not publishing (.local) hostname anymore
Date: Thu, 30 Jun 2016 18:12:12 +0000
Message-ID: <16625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16625
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In NixOS 16.03 (and master/unstable), the avahi service is unable to publish the hostname on the local network with multicast-DNS (AFAICT). This used to work (and still does) on NixOS 15.09, so it's a regression. In other words, this bug means that NixOS 16.03 (and newer) hosts are not discoverable on the network, but are able to discover NixOS 15.09 machines (and older).

Here is the log output from avahi starting up on NixOS 16.03:

```
$ journalctl --no-hostname --since=-5m -u avahi-daemon 
...
juni 30 19:51:02 systemd[1]: Starting Avahi daemon...
juni 30 19:51:02 systemd[1]: Started Avahi daemon.
juni 30 19:51:02 avahi-daemon[6217]: Found user 'avahi' (UID 10) and group 'avahi' (GID 10).
juni 30 19:51:02 avahi-daemon[6217]: Successfully dropped root privileges.
juni 30 19:51:02 avahi-daemon[6217]: avahi-daemon 0.6.31 starting up.
juni 30 19:51:02 avahi-daemon[6217]: Loading service file /nix/store/36xaci12166qsd3dz1k95nadl17ybjsr-avahi-0.6.31/etc/avahi/services/sftp-ssh.service.
juni 30 19:51:02 avahi-daemon[6217]: Loading service file /nix/store/36xaci12166qsd3dz1k95nadl17ybjsr-avahi-0.6.31/etc/avahi/services/ssh.service.
juni 30 19:51:02 avahi-daemon[6217]: *** WARNING: Detected another IPv4 mDNS stack running on this host. This makes mDNS unreliable and is thus not recommended. ***
juni 30 19:51:02 avahi-daemon[6217]: Joining mDNS multicast group on interface virbr0.IPv4 with address 192.168.122.1.
juni 30 19:51:02 avahi-daemon[6217]: New relevant interface virbr0.IPv4 for mDNS.
juni 30 19:51:02 avahi-daemon[6217]: Joining mDNS multicast group on interface vboxnet0.IPv4 with address 192.168.56.1.
juni 30 19:51:02 avahi-daemon[6217]: New relevant interface vboxnet0.IPv4 for mDNS.
juni 30 19:51:02 avahi-daemon[6217]: Joining mDNS multicast group on interface enp3s0.IPv4 with address 192.168.1.140.
juni 30 19:51:02 avahi-daemon[6217]: New relevant interface enp3s0.IPv4 for mDNS.
juni 30 19:51:02 avahi-daemon[6217]: Network interface enumeration completed.
juni 30 19:51:02 avahi-daemon[6217]: Server startup complete. Host name is mini.local. Local service cookie is 1211178254.
juni 30 19:51:02 avahi-daemon[6217]: Failed to add service 'mini' of type '_ssh._tcp', ignoring service group (/nix/store/36xaci12166qsd3dz1k95nadl17ybjsr-avahi-0.6.31/etc/avahi/services/ssh.service): Not permitt
juni 30 19:51:02 avahi-daemon[6217]: Failed to add service 'mini' of type '_sftp-ssh._tcp', ignoring service group (/nix/store/36xaci12166qsd3dz1k95nadl17ybjsr-avahi-0.6.31/etc/avahi/services/sftp-ssh.service): 
```

A couple of things to note:
- The WARNING about "[...] another IPv4 mDNS stack running on this host".
- The error message "Failed to add service 'mini' of type '_sftp-ssh._tcp'" interesting.

Compare that to the log on NixOS 15.09 (no warnings or errors):

```
$ journalctl --since=-5m -u avahi-daemon
...
Jun 30 20:00:01 nixos-laptop systemd[1]: Starting avahi-daemon.service...
Jun 30 20:00:01 nixos-laptop systemd[1]: Started avahi-daemon.service.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Found user 'avahi' (UID 10) and group 'avahi' (GID 10).
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Successfully dropped root privileges.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: avahi-daemon 0.6.31 starting up.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Loading service file /nix/store/f6gvgcll4cb71bf88fqfz33mxswwc4mp-avahi-0.6.31/etc/avahi/services/sftp-ssh.service.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Loading service file /nix/store/f6gvgcll4cb71bf88fqfz33mxswwc4mp-avahi-0.6.31/etc/avahi/services/ssh.service.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Joining mDNS multicast group on interface virbr0.IPv4 with address 192.168.122.1.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: New relevant interface virbr0.IPv4 for mDNS.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Joining mDNS multicast group on interface docker0.IPv4 with address 172.17.42.1.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: New relevant interface docker0.IPv4 for mDNS.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Joining mDNS multicast group on interface wlp2s0.IPv4 with address 192.168.1.244.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: New relevant interface wlp2s0.IPv4 for mDNS.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Network interface enumeration completed.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Registering new address record for 192.168.122.1 on virbr0.IPv4.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Registering new address record for 172.17.42.1 on docker0.IPv4.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Registering new address record for fe80::225:d3ff:fec9:1bb0 on wlp2s0.*.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Registering new address record for 192.168.1.244 on wlp2s0.IPv4.
Jun 30 20:00:01 nixos-laptop avahi-daemon[6408]: Registering HINFO record with values 'X86_64'/'LINUX'.
Jun 30 20:00:02 nixos-laptop avahi-daemon[6408]: Server startup complete. Host name is nixos-laptop.local. Local service cookie is 1214541291.
Jun 30 20:00:03 nixos-laptop avahi-daemon[6408]: Service "nixos-laptop" (/nix/store/f6gvgcll4cb71bf88fqfz33mxswwc4mp-avahi-0.6.31/etc/avahi/services/ssh.service) successfully established.
Jun 30 20:00:03 nixos-laptop avahi-daemon[6408]: Service "nixos-laptop" (/nix/store/f6gvgcll4cb71bf88fqfz33mxswwc4mp-avahi-0.6.31/etc/avahi/services/sftp-ssh.service) successfully established.
```
### Steps to reproduce
- Add to configuration.nix: `services.avahi = { enable = true; nssmdns = true; };`
- `ping nixos15-09.local``  (works)
- `ping nixos16-03.local` (fails)

Alternatively: `avahi-browse -at` and watch only 15.09 (and older) machines get listed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16625
