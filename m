From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd times out while waiting from server response
Date: Mon, 13 Mar 2017 12:46:49 +0000
Message-ID: <23708.c286097216@nixpkgs.nixlore.dev>
In-Reply-To: <23708@nixpkgs.nixlore.dev>
References: <23708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23708#issuecomment-286097216
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce this on a VM running on a company network where NTP requests to the outside world are filtered.

```
]$ sudo nix-shell -p nmap --command "nmap -sU -p 123 --script ntp-info 2.nixos.pool.ntp.org"

Starting Nmap 7.40 ( https://nmap.org ) at 2017-03-13 12:06 UTC
Nmap scan report for 2.nixos.pool.ntp.org (163.172.177.158)
Host is up (0.0017s latency).
Other addresses for 2.nixos.pool.ntp.org (not scanned): 62.210.5.240 51.15.140.216 188.165.224.26 2001:bc8:313f::1 2001:bc8:2717:100::1 2001:41d0:302:2100::1fb1 2001:bc8:32b1::1
rDNS record for 163.172.177.158: ntp4.itcompliance.dk
PORT    STATE         SERVICE
123/udp open|filtered ntp

Nmap done: 1 IP address (1 host up) scanned in 21.03 seconds
```

Nmap returns the same thing for every other external NTP server I tried.

NTP sync is fine after configuring my VM to use the locals NTP servers available on the network in `services.ntp.servers` :

```
$ sudo journalctl -b -u systemd-timesyncd
[...]
mars 13 12:25:27 nixos systemd-timesyncd[493]: Timed out waiting for reply from 195.154.41.195:123 (3.fr.pool.ntp.org).
mars 13 12:25:37 nixos systemd-timesyncd[493]: Timed out waiting for reply from 212.83.158.83:123 (3.fr.pool.ntp.org).
mars 13 12:25:47 nixos systemd-timesyncd[493]: Timed out waiting for reply from 95.81.173.155:123 (3.fr.pool.ntp.org).
mars 13 12:36:49 nixos systemd[1]: Stopping Network Time Synchronization...
mars 13 12:36:49 nixos systemd[1]: Stopped Network Time Synchronization.
mars 13 12:36:49 nixos systemd[1]: Starting Network Time Synchronization...
mars 13 12:36:49 nixos systemd[1]: Started Network Time Synchronization.
mars 13 12:36:42 nixos systemd-timesyncd[2857]: Synchronized to time server aa.bb.cc.dd:123 (ntp.domain.tld).
```

So it is entirely a network environment issue.
