From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Sun, 17 Jul 2016 17:07:02 +0000
Message-ID: <1248.c233192217@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-233192217
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian GNU/Linux 7

```
root@virt:~# cat /etc/hosts
127.0.0.1 localhost.localdomain localhost
10.0.0.4 virt.lan virt pvelocalhost

# The following lines are desirable for IPv6 capable hosts

::1     ip6-localhost ip6-loopback
fe00::0 ip6-localnet
ff00::0 ip6-mcastprefix
ff02::1 ip6-allnodes
ff02::2 ip6-allrouters
ff02::3 ip6-allhosts
```

pro/contra of resolving the own hostname to the first network interfaces ip instead of 127.0.0.1?

how would one get the first interfaces ip on systemd systems?

the workaround also fixes `hostname -f` for me: https://github.com/davidak/nixos-config/blob/d1fcef16470c567245fcb480c55f980b59bfc208/binary/configuration.nix#L32-L35

but `host localhost` puts the hostname before the domain:
`localhost.lan.davidak.de does not exist, try again`

on the debian maschine: `localhost has address 127.0.0.1`

it's still the case with debian style hosts: https://github.com/davidak/nixos-config/blob/2e3800c6d63211b9f8b25cb16f64ce999bba0507/binary/configuration.nix#L32-L43
