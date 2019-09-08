From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On unstable channel GRUB failed with ZFS root/boot
Date: Sun, 08 Sep 2019 16:21:53 +0000
Message-ID: <63765.c529218038@nixpkgs.nixlore.dev>
In-Reply-To: <63765@nixpkgs.nixlore.dev>
References: <63765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63765#issuecomment-529218038
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From Debian bug [#931896](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=931896#10) discussion:

> This means that your GRUB installation is misconfigured: in particular,
it means that the GRUB core image that your firmware is configured to
boot from is not the one that grub-install is writing to on upgrade,
which means that the core image and the loadable modules in /boot/grub/
are incompatible and you get this failure mode.

> This is not a bug in the new version of GRUB; any upgrade at all that
changed the interface between the core image and modules (which is not a
stable interface) would have exposed this.  Rather, it's a bug in the
way your system was installed or possibly in the way it has been
maintained since then...
