From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ISO boot: frequent graphics problems
Date: Fri, 26 Dec 2014 10:11:55 +0000
Message-ID: <4659.c68134340@nixpkgs.nixlore.dev>
In-Reply-To: <4659@nixpkgs.nixlore.dev>
References: <4659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4659#issuecomment-68134340
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm the problem you described seems similar to the case i have. If i change
kernel to anything newer than current stable (3.14 i think), udev hangs. If
i look into dmesg, it's unable to find firmwares.
On Dec 26, 2014 8:27 AM, "William A. Kennington III" <
notifications@github.com> wrote:

> This actually just failed on me today when upgrading to the latest version
> of nixos. I went from something build around 8/16/2014 on kernel 3.16.0 to
> something built on 12/25/2014 on kernel 3.18.1. It didn't fail right away,
> rather got all the way to booting through some of the systemd startup
> process and then hung systemd-udev waiting on the PCI-E device for the
> integrated GPU. Using nomodeset resolved all of my issues and the device no
> longer hangs. The platform is an ASUS AM1M-A with an Athlon 5350.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4659#issuecomment-68128525.
