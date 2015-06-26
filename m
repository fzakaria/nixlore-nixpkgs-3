From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Fri, 26 Jun 2015 17:36:42 +0000
Message-ID: <7132.c115802320@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-115802320
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.

I know I'm rather late to the party, but I have an issue which looks really equivalent to this one:

I've tried to install NixOS 14 and the pre 15 ISO on my ThinkPad X220. It fails withe the following lines in stage 1:

```
File descriptor 3 (/nix/store/...-initrd-fsinfo) leaked on lvm invocation. Parent PID 1: /nix/store/myj2p16wdpnbmb53iib3
No volume groups found
.
```

The above is listed ... 20 times or something... after that:

```
mounting /dev/root on /iso...
mount: mounting /dev/root on /mnt-root/iso failed: No such file or directory

An error occured in stage 1 of the boot process, which must mount the root filesystem on /mnt-root and then start stage 2. Press one of the following keys:

r) to reboot immediately
*) to ignore the error and continue
```

The above errors are printed with the 14.04 image as well as with the pre 15 image (The hashes are from pre 15).

I tried several things, all resulting in this:
- I tried to flash the stick with Unetbootin (wouldn't work accordingly to the wiki, as this is a UEFI notebook)
- Tried with `dd`
- Tried with copying the contents of the ISO by hand

none succeeded.

Can I somehow mount the `/mnt-root` by hand? If yes, how to?
