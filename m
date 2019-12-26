From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Thu, 26 Dec 2019 17:07:22 +0000
Message-ID: <76542.c569092900@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-569092900
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested/verified this with the following (very hacky) C program: [hostname-test.c](https://gist.github.com/primeos/8f7f8e1e95518076ef38924125a2f921)

Result:
```console
[root@nixos-unstable:~]# cat /etc/hosts 
127.0.0.1 localhost
::1 localhost
127.0.0.1 nixos-unstable.test.tld nixos-unstable
::1 nixos-unstable.test.tld nixos-unstable


[root@nixos-unstable:~]# ./hostname-test 
Hostname (IPv4): nixos-unstable
- Canonical name: nixos-unstable.test.tld
- Aliases: nixos-unstable nixos-unstable
Hostname (IPv6): nixos-unstable
- Canonical name: nixos-unstable.test.tld
- Aliases: nixos-unstable
Address: 127.0.0.1
- Canonical name: localhost
- Aliases:
Address: ::1
- Canonical name: localhost
- Aliases:

[root@nixos-unstable:~]# hostname -f
nixos-unstable.test.tld
```

Note: With `networking.enableIPv6 = false;` this will not print the FQDN for `hostname -f`:
```console
[root@nixos-unstable:~]# cat /etc/hosts
127.0.0.1 localhost

127.0.0.1 nixos-unstable.test.tld nixos-unstable


[root@nixos-unstable:~]# ./hostname-test 
Hostname (IPv4): nixos-unstable
- Canonical name: nixos-unstable.test.tld
- Aliases: nixos-unstable
Hostname (IPv6): nixos-unstable
- Canonical name: nixos-unstable
- Aliases: localhost
Address: 127.0.0.1
- Canonical name: localhost
- Aliases:
Address: ::1
- Canonical name: localhost
- Aliases: nixos-unstable

[root@nixos-unstable:~]# hostname -f
nixos-unstable
```

But that could be fixed by adding the entry for `::1` unconditionally.
