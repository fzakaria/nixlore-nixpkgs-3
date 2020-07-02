From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigbee2mqtt package & module
Date: Thu, 02 Jul 2020 19:33:41 +0000
Message-ID: <72320.c653185671@nixpkgs.nixlore.dev>
In-Reply-To: <72320@nixpkgs.nixlore.dev>
References: <72320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72320#issuecomment-653185671
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juaningan 
Thanks for reminding me about this pr.
Today I implemented a really simple test, which just tests if zigbee2mqtt fails with the correct error message.

I thought about writing a more thorough test, but did not find the time yet.
Qemu provides a way to set up an emulated serial device which connects to a character device on the host (usb-serial), this could be used to talk to zigbee2mqtt and emulate the missing zigbee usb device.
There is only a small bit of information regarding this capability of Qemu in the docs: https://www.qemu.org/docs/master/system/usb.html
But there is a small example to be found in the mail archive: https://www.redhat.com/archives/libvir-list/2013-January/msg00053.html

The largest hurdle to a thorough test is probably the part of implementing some kind of server, which connects to the character device and talks to zigbee2mqtt over the serial connection.
If you have an idea on to how implement such a thorough test, or just some pointers on improving my minimal test, any help is appreciated!
