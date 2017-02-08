From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Wed, 08 Feb 2017 19:18:18 +0000
Message-ID: <5829.c278432251@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-278432251
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin I can't give suggestions on how to fix it, but I have some ideas on how to debug it:

1. Instead of using the CD, grab yourself a USB stick (or a secondary hard drive if easier)
2. Use the NixOS image building scripts (on a working linux) to make yourself a bootable USB stick with a config that mostly matches the one we use on the bootable CD. I can go into more detail here if needed, even though I haven't done it myself.
3. Stick something into the NixOS config for your image that makes the booting system dump its kernel messages to the USB stick. I'm sure we can do it somehow, even though I don't have any concrete suggestions here.
4. Boot from the USB stick on your blank screen machine. Wait for a while, then go read the logs it dumps to the USB stick on another machine.
5. Learn WTF is causing this, adjust config, iterate from #2.

Sorry this is so painful, but without a serial console I can't think of many other options to even figure out what's wrong, let alone fix it. Others might have better ideas...
