From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-manager: 1.6.2 -> 1.8.2
Date: Sat, 16 Sep 2017 08:54:28 +0000
Message-ID: <29375.c329955859@nixpkgs.nixlore.dev>
In-Reply-To: <29375@nixpkgs.nixlore.dev>
References: <29375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29375#issuecomment-329955859
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped the applet version, @bkchr could you cherry-pick https://github.com/eqyiel/nixpkgs/commit/07b6a8f71d3ed53c9fd1fd81f0a856ee95cfb7b5?

I'm using both right now and it seems OK:
```
eqyiel@ayanami ~ % journalctl -u network-manager -b 0 -l | cat
-- Logs begin at Wed 2017-09-06 08:21:55 ACST, end at Sat 2017-09-16 18:23:01 ACST. --
Sep 16 18:19:25 ayanami systemd[1]: Starting Network Manager...
Sep 16 18:19:26 ayanami systemd[1]: Started Network Manager.
Sep 16 18:19:33 ayanami NetworkManager[1049]: libndp: ndp_sock_open: Failed to create ICMP6 socket.
Sep 16 18:19:33 ayanami NetworkManager[1049]: <error> [1505551773.9445] device (wlp3s0): addrconf6: failed to start neighbor discovery: failure creating libndp socket: Address family not supported by protocol (97)
Sep 16 18:19:33 ayanami dhclient[1441]: DHCPREQUEST on wlp3s0 to 255.255.255.255 port 67
Sep 16 18:19:33 ayanami dhclient[1441]: DHCPACK from 192.168.1.1
Sep 16 18:19:34 ayanami dhclient[1441]: bound to 192.168.1.174 -- renewal in 20729 seconds.
```
(the errors are related to having disabled ipv6)
