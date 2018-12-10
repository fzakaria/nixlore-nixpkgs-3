From: "RogerWeihrauch" <RogerWeihrauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe vboxsf fails, virtualbox-guest-additions
Date: Mon, 10 Dec 2018 19:51:08 +0000
Message-ID: <47061.c445949043@nixpkgs.nixlore.dev>
In-Reply-To: <47061@nixpkgs.nixlore.dev>
References: <47061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47061#issuecomment-445949043
X-GitHub-Login: RogerWeihrauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

howdy
I just ran "/mnt/VBoxLinuxAdditions.run" after mounting as root and got the same errors shown with dmesg. Seems modprobe does also not work: --- snip ---
VirtualBox Guest Additions: Building the VirtualBox Guest Additions kernel modules.  This may take a while.
update-initramfs: Generating /boot/initrd.img-4.18.0-0.bpo.1-amd64
VirtualBox Guest Additions: Running kernel modules will not be replaced until the system is restarted
VirtualBox Guest Additions: Starting.
VirtualBox Guest Additions: modprobe vboxsf failed --- snap ---
I noticed this swapping phenomenon on an earlier VBox releases already: that the vboxsf module was (sometimes) not (always) included/compiled/running after VBoxLinuxAdditions.run. Someone some clue on this?
Your help is very welcome.
Kind regards,
Roger
