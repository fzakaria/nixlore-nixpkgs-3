From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Sun, 17 Dec 2017 10:49:43 +0000
Message-ID: <32588.c352246916@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-352246916
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue with a Btrfs Raid1 over 5 disks (4\*3TB, 1\*10TB) in a HP Microserver n40l.

I tried bisecting it last week and got to the point where I believed that it was a problem with Linux 4.13 and later, as for me it works with 4.9/4.12 flawlessly. Still, I didn't have time (yet) to set up some other distribution with a recent kernel for comparison and while searching for a reason/solution didn't find anything in the kernel change-log, that would explain this behavior.

Also updated btrfs-progs (https://github.com/NixOS/nixpkgs/pull/32753), tried to add `preDeviceCommands = "btrfs device scan";` to my config - both to no avail.

@davidak: Since you say it happened with bcachefs as-well, i was probably looking in the wrong direction. Any hints for me where to look? Is linux 4.9.66 the kernel version that didn't work out for you, or the kernel of a recovery-setup?

**EDIT**: forgot to add the photo i took of the error, since i have no serial console. [Stage 1 fails](https://photos.app.goo.gl/DS2qXVDTlMA1O4VA2) because the array is my root filesystem.
