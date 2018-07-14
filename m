From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot customization for DSDT patch
Date: Sat, 14 Jul 2018 03:15:13 +0000
Message-ID: <38352.c404994725@nixpkgs.nixlore.dev>
In-Reply-To: <38352@nixpkgs.nixlore.dev>
References: <38352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38352#issuecomment-404994725
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I didn't use makeInitrd. Here's the system configuration that I last had: https://gist.github.com/joseph-long/5d301c4fae488890e41f8ebb63722465#file-configuration-nix-L38 (I'm currently using Kubuntu, so consider it untested with latest NixOS.)

I think the file referenced is a cpio archive as described here: https://delta-xi.net/#056

It turns out you can also load ACPI DSDT files in GRUB (*not* as CPIO archives) by storing them in the EFI partition and adding a line to your GRUB config, so that's what I'm doing now (since patching the initrd for Kubuntu seemed brittle).
