From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option boot.extraModprobeConfig not avaible in initrd
Date: Tue, 02 May 2017 23:30:42 +0000
Message-ID: <25456.c298789631@nixpkgs.nixlore.dev>
In-Reply-To: <25456@nixpkgs.nixlore.dev>
References: <25456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25456#issuecomment-298789631
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver hid_apple is part of initrd and it is loaded during the first boot phase without problems.

To configure a kernel module, you normally extend modprobe.conf. In NixOS you define boot.extraModprobeConfig. So far so good, but this do not work for modules, which are loaded during the first boot phase. In my special case the kernel module hid_apple, which I need for my Apple keyboard.
