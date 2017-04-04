From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Tue, 04 Apr 2017 18:23:15 +0000
Message-ID: <24556.c291588916@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-291588916
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden I'm not exactly an Arch Linux expert, but according to [1]... yes, I believe that should work! The difference being that you are creating `/etc/hostid` yourself (by copying the value from NixOS), instead of calling `sethostid()` in a C program, like they suggest in the guide (of course, that wouldn't work in your case, because the hostid must be equal to the one you set in your NixOS configuration).
Presumably, `mkinitcpio -p linux` will then copy the `/etc/hostid` file into the initramfs, so you should be good to go after that.

[1] https://wiki.archlinux.org/index.php/Installing_Arch_Linux_on_ZFS#After_the_first_boot
