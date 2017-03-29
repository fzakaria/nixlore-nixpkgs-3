From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Wed, 29 Mar 2017 11:54:54 +0000
Message-ID: <22014.c290067030@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-290067030
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My RPI boot partition always fills up when I deploy new versions of the kernel often enough. New boot files are put into /boot when a new kernel is installed. The solution is to perform a `sudo nix-collect-garbage -d`. **WARNING**: this will remove all previous generations of NixOS, so you won't be able to boot to an earlier version of the system. A `nixos-rebuild switch` *after* collecting garbage should clear the redundant `/boot` files, clearing up space.

In my personal case I can't switch even after collecting garbage. The message about not enough space being left is thrown *before* it actually cleans `/boot` AFAIK. I've had to delete files from /boot before. Be very careful with that, though, since you can render your system unbootable.
