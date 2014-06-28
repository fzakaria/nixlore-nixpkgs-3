From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Sat, 28 Jun 2014 10:28:55 +0000
Message-ID: <2079.c47423944@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-47423944
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody, can't remember if mm_freak or whoelse, installed nixos simply in a subdirectory like /nixos. Then somehow install grub in some device (probably a file in the host file system), and add this device to be chainloaded from the main bootloader. In the hope that grub supports set root=(...)/nixos.
Finally modified initrd from configuration.nix to change root to /nixos.
This is a great thing that should be documented somewhere, or be part of nix-assimilate, in that it keeps your existing partitions and system intact, yet you are able to run nixos natively.
I'm sure a large number of people (like me) would instantly install it.
