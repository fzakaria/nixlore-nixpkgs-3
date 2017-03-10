From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd times out while waiting from server response
Date: Fri, 10 Mar 2017 16:23:22 +0000
Message-ID: <23708.c285713731@nixpkgs.nixlore.dev>
In-Reply-To: <23708@nixpkgs.nixlore.dev>
References: <23708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23708#issuecomment-285713731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`date` should still work to set the system time.

Can you check if you can reach these services at all:

```
$ sudo nix-shell -p nmap --command "nmap -sU -p 123 --script ntp-info 0.nixos.pool.ntp.org"
Starting Nmap 7.40 ( https://nmap.org ) at 2017-03-10 16:22 UTC
Nmap scan report for 0.nixos.pool.ntp.org (193.225.118.130)
Host is up (0.030s latency).
Other addresses for 0.nixos.pool.ntp.org (not scanned): 149.202.97.123 178.162.214.194 178.79.160.57
rDNS record for 193.225.118.130: admin2.debrecen.hpc.niif.hu
PORT    STATE SERVICE
123/udp open  ntp
| ntp-info:
|_  receive time stamp: 2017-03-10T16:22:49

Nmap done: 1 IP address (1 host up) scanned in 11.17 seconds
```

If yes, do you see outgoing ndp traffic, when restarting systemd-timedsyncd:

```
sudo nix-shell -p tcpdump --command "tcpdump -i any port 123 -n"
```
