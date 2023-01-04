From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.gnome-disk-utility unable to find sgdisk
Date: Wed, 04 Jan 2023 00:54:23 +0000
Message-ID: <62749.c1370373793@nixpkgs.nixlore.dev>
In-Reply-To: <62749@nixpkgs.nixlore.dev>
References: <62749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62749#issuecomment-1370373793
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same thing on stable 22.11. Makes it impossible to properly format a USB stuck with Fat32! Also causes tons of errors when resizing and making partition images... very dangerous bug. The source of the error seems slightly different... I manually installed gptfdisk, restarted and still get the error. sgdisk segfaults when I ask it for a version.

```
$ sgdisk --version
GPT fdisk (sgdisk) version 1.0.9

Segmentation fault (core dumped)

```

https://gitlab.alpinelinux.org/alpine/aports/-/issues/13987

I worked around this issue by using Gparted instead. A user install did not work, I had to use a system configuration install.
