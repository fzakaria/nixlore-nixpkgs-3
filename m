From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Fri, 08 Nov 2019 22:48:44 +0000
Message-ID: <72401.c552020466@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-552020466
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the /boot device is not mounted in the initrd anymore 

How should it? The kernel doesn't know how the on-cd bootloader previously read from the boot file system, so looping over each available file system in the initrd is the only thing it can do. This could be made a bit smarter by having the bootloader obtain the uuid of that filesystem, and passing it in too, but `findiso=` is made the way it is, so it's probably not on us to change that.
