From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q: init at 1.7.1
Date: Mon, 15 Jul 2019 13:51:03 +0000
Message-ID: <64785.c511410700@nixpkgs.nixlore.dev>
In-Reply-To: <64785@nixpkgs.nixlore.dev>
References: <64785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64785#issuecomment-511410700
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a few examples on NixOS, and they worked:

```
[emmanuel@nixpkgs/]$ ps -ef | ./result/bin/q -H "SELECT UID,COUNT(*) cnt FROM - GROUP BY UID ORDER BY cnt DESC LIMIT 3"
root 142
emmanuel 38
dnscryp+ 1
[emmanuel@nixpkgs/]$ find /tmp -ls | ./result/bin/q "SELECT c5,c6,sum(c7)/1024.0/1024 AS total FROM - GROUP BY c5,c6 ORDER BY total desc"
find: ‘/tmp/systemd-private-3c2a8e4e6ebe4b49b4d9ddcdc8ad2b1e-systemd-timesyncd.service-OwVzMS’: Permission denied
find: ‘/tmp/systemd-private-3c2a8e4e6ebe4b49b4d9ddcdc8ad2b1e-rngd.service-gUete3’: Permission denied
find: ‘/tmp/systemd-private-3c2a8e4e6ebe4b49b4d9ddcdc8ad2b1e-accounts-daemon.service-uHyRVq’: Permission denied
find: ‘/tmp/systemd-private-3c2a8e4e6ebe4b49b4d9ddcdc8ad2b1e-systemd-logind.service-LsvPZC’: Permission denied
find: ‘/tmp/systemd-private-3c2a8e4e6ebe4b49b4d9ddcdc8ad2b1e-dnscrypt-proxy.service-vhY35O’: Permission denied
find: ‘/tmp/systemd-private-3c2a8e4e6ebe4b49b4d9ddcdc8ad2b1e-cups.service-gnZDg1’: Permission denied
find: ‘/tmp/systemd-private-3c2a8e4e6ebe4b49b4d9ddcdc8ad2b1e-rtkit-daemon.service-4PoYap’: Permission denied
root root 0.00122547149658
emmanuel users 2.47955322266e-05
[emmanuel@nixpkgs/]$ ps -ef | ./result/bin/q -H "SELECT UID,COUNT(*) cnt FROM - GROUP BY UID ORDER BY cnt DESC LIMIT 3"
root 140
emmanuel 38
dnscryp+ 1
```
