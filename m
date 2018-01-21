From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libvirt, KVM USB redirection fails
Date: Sun, 21 Jan 2018 06:02:45 +0000
Message-ID: <27199.c359226348@nixpkgs.nixlore.dev>
In-Reply-To: <27199@nixpkgs.nixlore.dev>
References: <27199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27199#issuecomment-359226348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably rather modify perms for a usb device via udev (I think this is actually sort of the generally accepted method) than run it as root. :/

If by auto redirection you mean automatically redirecting when you plug it in, I pleasantly discovered that's a thing by accident and it does in fact work with the udev solution. Presumably because it does keep it's ID.

I don't know why your device changes it's iD? I thought device IDs were static values....
Ah, unless whatever reflashing you're doing changes your ID. I think udev maybe has other matching functionality so maybe it can match on name for example? If there is actually anything you could match on, probably https://wiki.archlinux.org/index.php/udev#List_attributes_of_a_device should help find it.

I really don't know if this is a good idea at all, but maybe it would be possible to just shotgun get access to all usb devices.

It would be nice if the root cause for this could get fixed but I have no idea what the proper fix would be. I guess it's pretty useless to say this since that's probably what everyone wants.
