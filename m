From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules/virtualisation/qemu-vm: always enable serial console
Date: Sat, 05 May 2018 13:17:40 +0000
Message-ID: <40004.c386805119@nixpkgs.nixlore.dev>
In-Reply-To: <40004@nixpkgs.nixlore.dev>
References: <40004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40004#issuecomment-386805119
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, order is important, and I missed that :-)

Setting multiple `console=` will cause those consoles to be enabled, but kernel messages will normally only be sent to the preferred console (the last one passed), which will be the one `/dev/console` is pointing to (that will be the one normally used for initrd and systemd output).

So I fear this is also platform-specific, or what is `tty0` pointing to on qemu aarch32/aarch64 'virt' board?

Regarding `/dev/console`: We should probably should just use `/dev/console` in `modules/system/boot/stage-1-init.sh` instead of what we currently do (`tty1` for stage1, and parsing `cmdline` for stage2) /cc @edolstra
