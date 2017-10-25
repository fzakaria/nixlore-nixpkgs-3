From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Wed, 25 Oct 2017 22:29:30 +0000
Message-ID: <30760.c339493399@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-339493399
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the `console` parameter works. Note that on Hypervisor consoles (`hvc0`) our systemd automatically starts a getty. This behaviour is a little inconsistent.

Since most of our bootloaders (grub2 & syslinux/isolinux tested, systemd-boot probably not?) are also opening a serial console by default it would make sense that we do so too.
