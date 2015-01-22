From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot from USB fails on Asus VivoPC
Date: Thu, 22 Jan 2015 07:23:21 +0000
Message-ID: <3350.c70981045@nixpkgs.nixlore.dev>
In-Reply-To: <3350@nixpkgs.nixlore.dev>
References: <3350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3350#issuecomment-70981045
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seagreen the issue you were getting `mount: mounting /dev/root on /mnt-root/ failed: No such file or directory` it's because when your ISO was generated, it accuired some Volume Id that isn't equal to the `root=LABEL=NIXOS_ISO`. It should be generated with the proper volume ID `-V NIXOS_ISO` (for mkisofs) OR you can check what is your LABEL with `file -s nixos.iso` and set it on boot.

Then, at least in my case, I forgot to specify "-R" (rock) flag to `mkisofs`, and it went into a dead-loop on`waiting for device /mnt-root/iso/nix-store.squashfs to appear...`.
It was because `nix-store.squashfs` received a shorter (13 characters length) name like so `/mnt-root/iso/nix-store.squ`.

Hope someone will find it useful :)
