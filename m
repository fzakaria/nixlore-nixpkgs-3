From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Mon, 03 Apr 2017 14:19:43 +0000
Message-ID: <24556.c291157450@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-291157450
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, a ZFS pool is not supposed to be exported on shutdown or reboot. I believe it's supposed to be exported only when you need to move it between different machines.

See for example, the following email: http://git.net/ml/zfs-discuss/2011-06/msg00227.html

I suspect your problem may be that the host id is not properly set on the Arch Linux side when booting.

Specifically, when you set the host id on your Arch installation, are you sure that your new host ID has been copied into the initramfs?

Alternatively, you may try specifying the host ID as a kernel parameter, as specified in the link below.

See https://wiki.archlinux.org/index.php/ZFS#Incorrect_hostid
