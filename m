From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ISO boot: frequent graphics problems
Date: Sat, 06 Dec 2014 15:24:56 +0000
Message-ID: <4659.c65901376@nixpkgs.nixlore.dev>
In-Reply-To: <4659@nixpkgs.nixlore.dev>
References: <4659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4659#issuecomment-65901376
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The minimal ISO has no X, so it would make sense, but can the graphical grub cause any problems?

As I have previously complained, the new audit policy means that no 
startx-like workflow is even _supposed_ to work. This is not in-NixOS
policy, so as rolling back to systemd-216 or something like that got
rejected, there is no point in detailing it. Given a couple of other
previously minor issues, it is now more comfortable for me to work in
a framebuffer console most of the time. 

Running Qemu with -curses inside fbterm works really nice, but graphical
GRUB means I cannot easily edit kernel command line. As fbcon cannot be 
cleanly unloaded after loading, there is no way to eventually get 
a Qemu-curses-friendly 80x25 mode in NixOS console.

I am not going to immediately do a nice compact "script" recording of
a full NixOS installation process, but this also becomes easier with 
text-mode-only NixOS CD...
