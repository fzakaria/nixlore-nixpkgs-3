From: "melchips" <melchips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeBSD support
Date: Mon, 30 Mar 2020 12:53:05 +0000
Message-ID: <81459.c605980689@nixpkgs.nixlore.dev>
In-Reply-To: <81459@nixpkgs.nixlore.dev>
References: <81459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81459#issuecomment-605980689
X-GitHub-Login: melchips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see an ip address in freebsd configured. However I cannot reach the VM.
> This command is more or less what we use in NixOS to get userspace networking with qemu.

Hello,

Maybe it's not related at all, but I noticed that my windows 10 VM, using virtio for network is not working anymore since my upgrade to 20.03 channel.

As a matter of fact, packets emitted from the host to the VM are correctly received on the VM, but packets from the VM to the host are not received and don't appear with tcpdump on the host.

By switching the virtual network card model to e1000e, networking is working properly again.

**Could-you try setting the model to e1000e**, maybe "virtio" is not working for you also, or there is a problem between the virtio modules on the VM and the host.

If no model is working for you, your network configuration may lack something...

Regards.
