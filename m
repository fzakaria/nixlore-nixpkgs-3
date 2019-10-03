From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Date: Thu, 03 Oct 2019 04:12:30 +0000
Message-ID: <70301.c537777214@nixpkgs.nixlore.dev>
In-Reply-To: <70301@nixpkgs.nixlore.dev>
References: <70301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70301#issuecomment-537777214
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed I have two network managers running and conflicting with one another.

```
~ >  systemctl status network-manager.service                                                                                                                                          2709ms
● network-manager.service - Network Manager
   Loaded: error (Reason: Unit network-manager.service failed to load properly: File exists.)
   Active: inactive (dead)
     Docs: man:NetworkManager(8)

Oct 03 10:18:50 nixos systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Oct 03 10:22:22 nixos systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Oct 03 10:58:23 nixos systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Oct 03 12:00:47 nixos systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Oct 03 12:02:46 nixos systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Oct 03 12:02:51 nixos systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Oct 03 12:05:41 nixos systemd[1]: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.



 ~ > systemctl status NetworkManager.service
● NetworkManager.service - Network Manager
   Loaded: loaded (/nix/store/8zjq826n6ygvp30krn9x1cmymj66yvf1-network-manager-1.18.2/etc/systemd/system/NetworkManager.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/86bzp3yjgxaiw6mjlj9b2a6k816mqdp6-system-units/NetworkManager.service.d
           └─NetworkManager-ovs.conf, overrides.conf
   Active: active (running) since Thu 2019-10-03 10:18:41 +08; 1h 47min ago
     Docs: man:NetworkManager(8)
 Main PID: 2645 (NetworkManager)
       IP: 0B in, 144B out
    Tasks: 4
   Memory: 19.6M
      CPU: 231ms
   CGroup: /system.slice/NetworkManager.service
           ├─2645 /nix/store/8zjq826n6ygvp30krn9x1cmymj66yvf1-network-manager-1.18.2/sbin/NetworkManager --no-daemon
           └─2662 /nix/store/52d41fxhm7pfxyy9gbyd4b1pswmc6c0r-dhcp-4.4.1/bin/dhclient -d -q -sf /nix/store/8zjq826n6ygvp30krn9x1cmymj66yvf1-network-manager-1.18.2/libexec/nm-dhcp-helper -p>

Oct 03 10:18:41 nixos systemd[1]: Starting Network Manager...
Oct 03 10:18:41 nixos systemd[1]: Started Network Manager.
Oct 03 10:18:41 nixos dhclient[2662]: DHCPREQUEST for 192.168.1.12 on enp0s31f6 to 255.255.255.255 port 67
Oct 03 10:18:41 nixos dhclient[2662]: DHCPACK of 192.168.1.12 from 192.168.1.1
Oct 03 10:18:41 nixos dhclient[2662]: bound to 192.168.1.12 -- renewal in 37224 seconds.
```

Now the question is service name was changed and now we have 2 services compete to start how to disable the old service. 

```
 sudo systemctl disable network-manager.service
Failed to disable unit: File /etc/systemd/system/network-online.target.wants/NetworkManager-wait-online.service: Read-only file system
```
