From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "vlock -ans" as a user fails because of permission
Date: Mon, 15 Jun 2015 06:05:47 +0000
Message-ID: <8337.c111936599@nixpkgs.nixlore.dev>
In-Reply-To: <8337@nixpkgs.nixlore.dev>
References: <8337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8337#issuecomment-111936599
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this works on my machine is because it is started as root user. And it's probably not a good idea to allow access to `/proc/sys/kernel/sysrq` to normal users directly.

It works on Debian however, because the `vlock-main` binary is setuid-root:

```
-rwsr-xr-x root/root     31384 2014-07-15 23:11 ./usr/sbin/vlock-main
```
