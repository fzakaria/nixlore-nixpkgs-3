From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch produces warnings about systemd-udev-settle service
Date: Tue, 17 Jan 2017 22:53:51 +0000
Message-ID: <21954.c273327052@nixpkgs.nixlore.dev>
In-Reply-To: <21954@nixpkgs.nixlore.dev>
References: <21954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21954#issuecomment-273327052
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue. It also delays restarting of other units (probably dependent services) after upgrade.

I do:

```
$ systemctl stop systemd-udev-settle.service
```

as a workaround when this happens, so that the other services can restart faster.
It only happens on my physical machine. My v-server never had this problem.
