From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Same Kernel installed again?
Date: Fri, 05 May 2017 09:41:48 +0000
Message-ID: <25513.c299423674@nixpkgs.nixlore.dev>
In-Reply-To: <25513@nixpkgs.nixlore.dev>
References: <25513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25513#issuecomment-299423674
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>And if you rebuild again?

@7c6f434c the kernel don't get updated and is the same after reboot.

```
# nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.1098.a162c6c828/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.1098.a162c6c828/nixexprs.tar.xz’... [4079/9180 KiB, 2003.8 KiB/s]
unpacking channels...
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
the following new units were started: systemd-timesyncd.service, systemd-vconsole-setup.service
```

I think the timestamp is the time when the kernel was built. So if the cgroups patches was applied it should change, right? Or is that changed via `SOURCE_DATE_EPOCH` to a time where the kernel was released, so that would explain why is does not change.
