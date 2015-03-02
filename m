From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 02 Mar 2015 15:49:57 +0000
Message-ID: <4678.c76736052@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-76736052
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried memtest through unetbootin. The boot entry is there, but it starts NixOS instead of memtest. Probably because Unetbootin replaces the 'kernel' with its own. It thinks `memtest.bin` is a kernel, so it replaces that.

I tried the same with the original NixOS ISO, but it results in the same problem, so at least it's not a step down.
I searched around a bit for running memtest through unetbootin, but other distributions have this problem. Fixing this might be a small change (again), but going through Unetbootins code to find out how to get a correct boot-entry is quite a pain.
I would suggest to leave this issue as it is. It can be fixed later on NixOS's side in a new PR, or perhaps through a fix in Unetbootin.
