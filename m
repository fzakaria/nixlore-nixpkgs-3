From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-boxes: can't start vms created in different versions
Date: Thu, 18 Aug 2022 19:04:52 +0000
Message-ID: <57931.c1219842471@nixpkgs.nixlore.dev>
In-Reply-To: <57931@nixpkgs.nixlore.dev>
References: <57931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57931#issuecomment-1219842471
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem again since #136789 added `qemu` back into $PATH.

libvirt [appears to require](https://libvirt.org/formatdomain.html#devices) that the path in `<emulator>` is absolute:

> The contents of the `emulator` element specify the fully qualified path to the device model emulator binary. The [capabilities XML](https://libvirt.org/formatcaps.html) specifies the recommended default emulator to use for each particular domain type / architecture combination.

so just putting `qemu` in there is unfortunately probably not going to work (if anyone can even work out which bit of software is responsible for generating that path; I couldn't find anything relevant in Boxes, but I was also relying entirely on grep so it's very possible I missed it).

I can't see a way of fixing this apart from removing qemu from $PATH again and requiring that qemu be installed alongside Boxes.
