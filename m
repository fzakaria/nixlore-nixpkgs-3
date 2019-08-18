From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 18 Aug 2019 21:37:03 +0000
Message-ID: <57429.c522357842@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#issuecomment-522357842
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig
```
subtest: check ETag if serving Nix store paths
webserver: must succeed: curl -v http://localhost/index.html 2>&1 | sed -n -e "s/^< [Ee][Tt][Aa][Gg]: *//p"
webserver: exit status 0
(0.09 seconds)
webserver: must succeed: curl -w "%{http_code}" -X HEAD -H 'If-None-Match: "kiknk38sjy9v04fwamhgg44ndvysncix"' http://localhost/index.html
webserver# Warning: Setting custom HTTP method to HEAD with -X/--request may not work the
webserver# Warning: way you want. Consider using -I/--head instead.
webserver: exit status 0
(0.03 seconds)
webserver: must succeed: /nix/store/9abnqf2zs2af91mla0ix553vyxh7g0lh-nixos-system-newwebserver-19.09.git.deb8cfd/bin/switch-to-configuration test
webserver# [   11.910081] dhcpcd[722]: eth0: Router Advertisement from fe80::2
webserver# [   11.911956] dhcpcd[722]: eth0: adding address fec0::5054:ff:fe12:3456/64
webserver# [   11.914619] dhcpcd[722]: eth0: adding route to fec0::/64
webserver# [   11.917422] dhcpcd[722]: eth0: adding default route via fe80::2
webserver# [   12.590447] nixos[730]: switching to system configuration /nix/store/9abnqf2zs2af91mla0ix553vyxh7g0lh-nixos-system-newwebserver-19.09.git.deb8cfd
webserver# stopping the following units: nginx-config-reload.service, nscd.service
webserver# [   12.615183] systemd[1]: Stopped target Local File Systems.
webserver# [   12.621451] systemd[1]: Stopped target All Network Interfaces (deprecated).
webserver# [   12.626904] systemd[1]: nginx-config-reload.service: Succeeded.
webserver# [   12.631655] systemd[1]: Stopped nginx-config-reload.service.
webserver# [   12.641895] systemd[1]: Stopping Name Service Cache Daemon...
webserver# [   12.654790] systemd[1]: nscd.service: Succeeded.
webserver# [   12.665346] systemd[1]: Stopped Name Service Cache Daemon.
webserver# [   12.669156] systemd[1]: Stopped target Remote File Systems.
webserver# activating the configuration...
webserver# [   13.846253] systemd[1]: Reloading.
webserver# [   14.086708] systemd-fstab-generator[864]: Checking was requested for "store", but it is not a device.
webserver# [   14.092839] systemd-fstab-generator[864]: Checking was requested for "shared", but it is not a device.
webserver# [   14.098623] systemd-fstab-generator[864]: Checking was requested for "xchg", but it is not a device.
webserver# setting up tmpfiles
webserver# restarting the following units: network-addresses-eth1.service
webserver# [   14.411064] systemd[1]: network-local-commands.service: Succeeded.
webserver# [   14.414740] systemd[1]: Stopped Extra networking commands..
webserver# [   14.417935] systemd[1]: Stopping Extra networking commands....
webserver# [   14.424431] systemd[1]: network-setup.service: Succeeded.
webserver# [   14.430591] systemd[1]: Stopped Networking Setup.
webserver# [   14.450544] systemd[1]: Stopping Networking Setup...
webserver# [   14.454923] systemd[1]: Stopping Address configuration of eth1...
webserver# [   14.462867] 9scg4gvwmji8yw8ac73s516w3jwibzjq-unit-script-network-addresses-eth1-pre-stop[874]: /nix/store/9scg4gvwmji8yw8ac73s516w3jwibzjq-unit-script-network-addresses-eth1-pre-stop: line 6: /run/nixos/network/routes/eth1: No such file or directory
webserver# [   14.475282] 9scg4gvwmji8yw8ac73s516w3jwibzjq-unit-script-network-addresses-eth1-pre-stop[874]: deleting address 192.168.1.2/24... done
webserver# [   14.488863] systemd[1]: network-addresses-eth1.service: Succeeded.
webserver# [   14.493069] systemd[1]: Stopped Address configuration of eth1.
webserver# [   14.496286] systemd[1]: Starting Address configuration of eth1...
webserver# [   14.543752] md8b9qyr6r6vjl66br6ap9b5as22fqn9-unit-script-network-addresses-eth1-start[878]: adding address 192.168.1.1/24... done
webserver# [   14.563680] systemd[1]: Started Address configuration of eth1.
webserver# [   14.573148] systemd[1]: Starting Networking Setup...
webserver# starting the following units: nginx-config-reload.service, nscd.service
webserver# [   14.630386] systemd[1]: Condition check resulted in File System Check on Root Device being skipped.
webserver# [   14.638203] systemd[1]: Reached target Local File Systems.
webserver# [   14.665714] systemd[1]: Reached target All Network Interfaces (deprecated).
webserver# [   14.672913] systemd[1]: Reached target Remote File Systems.
webserver# [   14.728108] systemd[1]: Condition check resulted in FUSE Control File System being skipped.
webserver# [   14.735574] systemd[1]: Condition check resulted in Kernel Configuration File System being skipped.
webserver# [   14.741661] systemd[1]: Starting Name Service Cache Daemon...
webserver# [   14.752923] systemd[1]: Started nginx-config-reload.service.
webserver# [   14.794703] nscd[897]: 897 monitoring file `/etc/passwd` (1)
webserver# [   14.804899] systemd[1]: Started Networking Setup.
webserver# [   14.814476] nscd[897]: 897 monitoring directory `/etc` (2)
webserver# [   14.825362] systemd[1]: Started Name Service Cache Daemon.
webserver# [   14.829930] nscd[897]: 897 monitoring file `/etc/group` (3)
webserver# [   14.838845] nscd[897]: 897 monitoring directory `/etc` (2)
webserver# [   14.861541] systemd[1]: Starting Extra networking commands....
webserver# [   14.870174] nscd[897]: 897 monitoring file `/etc/hosts` (4)
webserver: exit status 0
(3.25 seconds)
webserver# [   14.873594] systemd[1]: Started Extra networking commands..
webserver# [   14.876806] nscd[897]: 897 monitoring directory `/etc` (2)
webserver: must succeed: curl -v http://localhost/index.html 2>&1 | sed -n -e "s/^< [Ee][Tt][Aa][Gg]: *//p"
webserver# [   14.881266] nscd[897]: 897 monitoring file `/etc/resolv.conf` (5)
webserver# [   14.895692] nscd[897]: 897 monitoring directory `/etc` (2)
webserver# [   14.901782] nscd[897]: 897 monitoring file `/etc/services` (6)
webserver# [   14.906164] systemd[1]: Reloading Nginx Web Server.
webserver# [   14.914249] nscd[897]: 897 monitoring directory `/etc` (2)
webserver# [   14.917200] nscd[897]: 897 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
webserver# [   14.926180] nscd[897]: 897 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
webserver# [   14.947036] systemd[1]: Reloaded Nginx Web Server.
webserver# [   14.952421] nixos[730]: finished switching to system configuration /nix/store/9abnqf2zs2af91mla0ix553vyxh7g0lh-nixos-system-newwebserver-19.09.git.deb8cfd
webserver: exit status 0
(0.10 seconds)
webserver: must succeed: curl -w "%{http_code}" -X HEAD -H 'If-None-Match: "kiknk38sjy9v04fwamhgg44ndvysncix"' http://localhost/index.html
webserver# Warning: Setting custom HTTP method to HEAD with -X/--request may not work the
webserver# Warning: way you want. Consider using -I/--head instead.
webserver: exit status 0
(0.03 seconds)
error: Old ETag "kiknk38sjy9v04fwamhgg44ndvysncix" is the same as "kiknk38sjy9v04fwamhgg44ndvysncix" at (eval 21) line 23, <__ANONIO__> line 452.
(3.51 seconds)
```
