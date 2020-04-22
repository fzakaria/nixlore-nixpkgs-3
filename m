From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renewals fail due to DNS being unavailable during switch
Date: Wed, 22 Apr 2020 21:20:17 +0000
Message-ID: <85794.c618046574@nixpkgs.nixlore.dev>
In-Reply-To: <85794@nixpkgs.nixlore.dev>
References: <85794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-618046574
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am rather confused. AFAIK `systemd-resolved` should be DBUS-activated, so once it is `stop`'d  requests should be buffered to it and it should be started on demand... but that isn't happening:

```
[root@arianvp:~]# systemctl stop systemd-resolved

[root@arianvp:~]# ping google.com
ping: google.com: Name or service not known

[root@arianvp:~]# systemctl start systemd-resolved

[root@arianvp:~]# ping google.com
PING google.com (74.125.128.101) 56(84) bytes of data.
64 bytes from ec-in-f101.1e100.net (74.125.128.101): icmp_seq=1 ttl=45 time=4.42 ms


```
