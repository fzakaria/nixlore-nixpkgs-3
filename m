From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Encrypted root filesystem regression
Date: Thu, 11 Jun 2015 02:46:09 +0000
Message-ID: <7859.c110981167@nixpkgs.nixlore.dev>
In-Reply-To: <7859@nixpkgs.nixlore.dev>
References: <7859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7859#issuecomment-110981167
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue, here, and it seems the advertised fix isn't working for me.

I added kernelParams = [ "boot.shell_on_fail" ]; so I could debug the issue. The cryptsetup on my initrd is 1.6.7 indeed rather than 1.6.3, so it looks like I do have change fd588f9 in my channels. Yet I still get the infamous "Cannot initialize device-mapper. Is dm_mod kernel module loaded?" error message when trying to cryptsetup luksOpen /dev/sdb2 cryptnix, which I believe is the failing boot step. lsmod shows that dm_mod is loaded, and dmesg | less shows that device-mapper is initialised and that sdb is detected, etc.
