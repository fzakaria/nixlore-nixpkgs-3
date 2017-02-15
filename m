From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Wed, 15 Feb 2017 01:17:54 +0000
Message-ID: <5829.c279889169@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-279889169
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually trying (in baby steps) to improve the image building processes as we speak/write (fixing up a PR I made to speed it up significantly in virtualized environments) 😄

I think the key parts you'll want are [this page](https://nixos.org/wiki/Installing_NixOS_from_a_USB_stick) which should (I haven't tested it) let you just dd your image onto a USB stick (or if that doesn't work, that unetbootin part probably will). To get the iso file, [this page](https://nixos.org/wiki/Creating_a_NixOS_live_CD) should do the trick. Once you have it building an ISO from a configuration of your choice, I'd probably enable rsyslog in and configure it to dump kernel messages to a file on the USB stick, http://unix.stackexchange.com/a/89229. Then just build the ISO, `dd` it to your USB stick, let it boot, and when you get a blank screen, check the log file on the stick from another machine.

I obviously haven't tested any of this but I don't see why it shouldn't work with some massaging. You'll probably need some filesystem config to get it to mount the usb stick RW after booting at a mount point you know.
