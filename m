From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Tue, 19 Jul 2016 18:20:15 +0000
Message-ID: <15361.c233720961@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-233720961
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service was working, then I rebooted - now it is not, and here is what systemctl status says:

`````` bash
● transmission.service - Transmission BitTorrent Service
   Loaded: loaded (/nix/store/pc146ia54cq17f2sxak5ncvy62sbk4c9-unit-transmission.service/transmission.service; bad; vendor preset: enabled)
   Active: active (running) since Tue 2016-07-19 20:15:57 CEST; 53s ago
  Process: 880 ExecStartPre=/nix/store/i7hx6w6zy3bv53f2xm1r23ya8qbzn4is-bash-4.3-p42/bin/bash -c mkdir -p /var/lib/transmission /var/lib/transmission/.config/transmission-daemon /var/lib/transmission/Downloads /var/lib/transmission/.incomp
 Main PID: 886 (transmission-da)
   CGroup: /system.slice/transmission.service
           └─886 /nix/store/wbjqmalsp5s16587bv2f4x4rhx6ml3h7-transmission-2.92/bin/transmission-daemon -f --port 9091

Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] RPC Server Whitelist enabled (rpc-server.c:1114)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] UDP Failed to set receive buffer: requested 4194304, got 425984 (tr-udp.c:84)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] UDP Please add the line "net.core.rmem_max = 4194304" to /etc/sysctl.conf (tr-udp.c:89)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] UDP Failed to set send buffer: requested 1048576, got 425984 (tr-udp.c:95)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] UDP Please add the line "net.core.wmem_max = 1048576" to /etc/sysctl.conf (tr-udp.c:100)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] DHT Reusing old id (tr-dht.c:307)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] DHT Bootstrapping from 100 IPv4 nodes (tr-dht.c:156)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] Using settings from "/var/lib/transmission/.config/transmission-daemon" (daemon.c:528)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] Saved "/var/lib/transmission/.config/transmission-daemon/settings.json" (variant.c:1266)
Jul 19 20:15:59 g190 transmission-daemon[886]: [2016-07-19 20:15:59.596] Port Forwarding State changed from "Not forwarded" to "???" (port-forwarding.c:92)
```bash
``````
