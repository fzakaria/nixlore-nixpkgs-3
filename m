From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network manager on KDE: can't configure network
Date: Tue, 26 Feb 2019 13:43:41 +0000
Message-ID: <56410.c467442700@nixpkgs.nixlore.dev>
In-Reply-To: <56410@nixpkgs.nixlore.dev>
References: <56410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56410#issuecomment-467442700
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically, both NetworkManager-wait-online.service and NetworkManager-dispatcher.service are dead:

    [leo@colnixos:~]$ sudo systemctl status NetworkManager-dispatcher.service 
    ● NetworkManager-dispatcher.service - Network Manager Script Dispatcher Service
       Loaded: loaded (/nix/store/b9siz8grm9x8y9p0rbvrrwfaa80hvadb-network-manager-1.14.4/etc/systemd/system/NetworkManager-dispatcher.service; enabled; vendor preset: enabled)
      Drop-In: /nix/store/65c2srz4dn2f40ac07dmcg86pqqabmwf-system-units/NetworkManager-dispatcher.service.d
               └─overrides.conf
       Active: inactive (dead) since Tue 2019-02-26 14:32:48 CET; 8min ago
      Process: 31842 ExecStart=/nix/store/b9siz8grm9x8y9p0rbvrrwfaa80hvadb-network-manager-1.14.4/libexec/nm-dispatcher (code=exited, status=0/SUCCESS)
     Main PID: 31842 (code=exited, status=0/SUCCESS)
    
    févr. 26 14:32:38 colnixos systemd[1]: Starting Network Manager Script Dispatcher Service...
    févr. 26 14:32:38 colnixos systemd[1]: Started Network Manager Script Dispatcher Service.
    févr. 26 14:32:38 colnixos nm-dispatcher[31842]: req:1 'dhcp4-change' [enp0s31f6]: new request (1 scripts)
    févr. 26 14:32:38 colnixos nm-dispatcher[31842]: req:1 'dhcp4-change' [enp0s31f6]: start running ordered scripts...
    
    [leo@colnixos:~]$ sudo systemctl status NetworkManager-wait-online.service 
    ● NetworkManager-wait-online.service - Network Manager Wait Online
       Loaded: loaded (/nix/store/b9siz8grm9x8y9p0rbvrrwfaa80hvadb-network-manager-1.14.4/etc/systemd/system/NetworkManager-wait-online.service; linked; vendor preset: enabled)
       Active: inactive (dead)
         Docs: man:nm-online(1)
    
and network-manager.service is not really helpful:

    -- Reboot --
    févr. 26 13:10:36 colnixos systemd[1]: Starting Network Manager...
    févr. 26 13:10:44 colnixos systemd[1]: Started Network Manager.
    févr. 26 13:10:50 colnixos dhclient[1500]: DHCPREQUEST for XXX.XXX.102.113 on enp0s31f6 to 255.255.255.255 port 67
    févr. 26 13:10:53 colnixos dhclient[1500]: DHCPREQUEST for XXX.XXX.102.113 on enp0s31f6 to 255.255.255.255 port 67
    févr. 26 13:10:53 colnixos dhclient[1500]: DHCPACK of XXX.XXX.102.113 from XXX.XXX.102.7
    févr. 26 13:10:54 colnixos dhclient[1500]: bound to XXX.XXX.102.113 -- renewal in 1744 seconds.
    févr. 26 13:39:57 colnixos dhclient[1500]: DHCPREQUEST for XXX.XXX.102.113 on enp0s31f6 to XXX.XXX.102.7 port 67
    févr. 26 13:39:57 colnixos dhclient[1500]: DHCPACK of XXX.XXX.102.113 from XXX.XXX.102.7
    févr. 26 13:39:58 colnixos dhclient[1500]: bound to XXX.XXX.102.113 -- renewal in 1421 seconds.
    févr. 26 14:03:39 colnixos dhclient[1500]: DHCPREQUEST for XXX.XXX.102.113 on enp0s31f6 to XXX.XXX.102.7 port 67
    févr. 26 14:03:39 colnixos dhclient[1500]: DHCPACK of XXX.XXX.102.113 from XXX.XXX.102.7
    févr. 26 14:03:39 colnixos dhclient[1500]: bound to XXX.XXX.102.113 -- renewal in 1739 seconds.
    févr. 26 14:32:38 colnixos dhclient[1500]: DHCPREQUEST for XXX.XXX.102.113 on enp0s31f6 to XXX.XXX.102.7 port 67
    févr. 26 14:32:38 colnixos dhclient[1500]: DHCPACK of XXX.XXX.102.113 from XXX.XXX.102.7
    févr. 26 14:32:38 colnixos dhclient[1500]: bound to XXX.XXX.102.113 -- renewal in 1747 seconds.
