From: "lminaudier" <lminaudier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Tue, 08 Nov 2016 12:30:26 +0000
Message-ID: <6265.c259124395@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-259124395
X-GitHub-Login: lminaudier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am trying to install NixOS on a Dell XPS 13 (9350, late 2016).
I have created a bootable usb stick via `dd` command, disabled _Secure Boot_ and moves from `RaidOn` to `AHCI` in BIOS settings. 

But I still get an error on stage 1

```
mount: mounting /dev/root on /mnt-root/iso failed: No such file or directory
```

when I try to boot on the stick.

I think I have labelled my partition correctly with `NIXOS_ISO`. Here is the output of `e2label`.

```
$ sudo e2label /dev/sda1
e2label: Bad magic number in super-block while trying to open /dev/sda1
/dev/sda1 contains a iso9660 file system labelled 'NIXOS_ISO'
```

`/dev/sda` is my usb stick and I boot with UEFI.

I tried with `16.09` and `17.03-pre` version, same issue.

There is probably something that I am missing or doing wrongly but I can't spot it.

By any chance, do you have any clue ?

EDIT

I tried to boot with legacy mode and reached the same error.
