From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Sun, 18 Jan 2015 22:57:08 +0000
Message-ID: <5832.c70430722@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70430722
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman just tried, unfortunately it didn't help :-/  
however if I put `sleep 5` to preStart of the `systemd.services.nginx`, then it starts on reboot

```
Jan 18 23:51:03 www systemd[1]: Started Networking Setup.
Jan 18 23:51:03 www systemd[1]: Starting Extra networking commands....
Jan 18 23:51:03 www dhcpcd[1267]: DUID 00:01:00:01:##:##:##:##:##:##:##:##:##:##
Jan 18 23:51:03 www dhcpcd[1267]: eth0: IAID ##:##:##:##
Jan 18 23:51:03 www systemd[1]: Started Extra networking commands..
Jan 18 23:51:03 www systemd[1]: Starting Network.
Jan 18 23:51:03 www systemd[1]: Reached target Network.
Jan 18 23:51:03 www systemd[1]: Starting Postfix mail server...
Jan 18 23:51:03 www systemd[1]: Starting Execute /etc/rc.local...
Jan 18 23:51:03 www systemd[1]: Starting Nginx Web Server...
Jan 18 23:51:03 www kernel: io scheduler deadline registered
Jan 18 23:51:03 www systemd[1]: Started Execute /etc/rc.local.
Jan 18 23:51:04 www dhcpcd[1267]: eth0: soliciting an IPv6 router
Jan 18 23:51:04 www postfix/postfix-script[1383]: starting the Postfix mail system
Jan 18 23:51:04 www systemd[1]: Started Postfix mail server.
Jan 18 23:51:04 www postfix/master[1384]: daemon started -- version 2.8.12, configuration /var/postfix/conf
Jan 18 23:51:04 www kernel: NET: Registered protocol family 17
Jan 18 23:51:04 www dhcpcd[1267]: eth0: rebinding lease of ##.##.###.###
Jan 18 23:51:06 www ntpd[1113]: Listen normally on 4 eth0 [####:####:#:###::####]:123
Jan 18 23:51:06 www ntpd[1113]: Listen normally on 5 eth0 [fe80::###:####:####:####%2]:123
Jan 18 23:51:06 www ntpd[1113]: new interface(s) found: waking up resolver
Jan 18 23:51:06 www ntpd[1113]: 18 Jan 23:51:06 ntpd[1113]: Listen normally on 4 eth0 [####:####:#:###::####]:123
Jan 18 23:51:06 www ntpd[1113]: 18 Jan 23:51:06 ntpd[1113]: Listen normally on 5 eth0 [fe80::###:####:####:####%2]:123
Jan 18 23:51:06 www ntpd[1113]: 18 Jan 23:51:06 ntpd[1113]: new interface(s) found: waking up resolver
Jan 18 23:51:08 www dhcpcd[1267]: eth0: leased ##.##.###.### for 21600000 seconds
Jan 18 23:51:08 www dhcpcd[1267]: eth0: adding route to ##.##.###.0/24
Jan 18 23:51:08 www dhcpcd[1267]: eth0: adding default route via ##.##.###.1
Jan 18 23:51:08 www systemd[1]: Started Nginx Web Server.
Jan 18 23:51:08 www systemd[1]: Starting Multi-User System.
Jan 18 23:51:08 www systemd[1]: Reached target Multi-User System.
```

between `Jan 18 23:51:03 www systemd[1]: Starting Nginx Web Server...` and
`Jan 18 23:51:08 www systemd[1]: Started Nginx Web Server.` I can see these important lines:

```
Jan 18 23:51:04 www dhcpcd[1267]: eth0: soliciting an IPv6 router

Jan 18 23:51:04 www kernel: NET: Registered protocol family 17
Jan 18 23:51:04 www dhcpcd[1267]: eth0: rebinding lease of ##.##.###.###

Jan 18 23:51:08 www dhcpcd[1267]: eth0: leased ##.##.###.### for 21600000 seconds
Jan 18 23:51:08 www dhcpcd[1267]: eth0: adding route to ##.##.###.0/24
Jan 18 23:51:08 www dhcpcd[1267]: eth0: adding default route via ##.##.###.1
```
