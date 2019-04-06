From: "bjeanes" <bjeanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Sat, 06 Apr 2019 21:56:41 +0000
Message-ID: <7132.c480541043@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-480541043
X-GitHub-Login: bjeanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By using rEFInd to alter the boot options (I looked at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh to get a sense of what they were) to: 

```
initrd=boot\initrd boot.shell_on_fail
```

I was able to see that /dev/root was not defined. However, any of the following boot variants allowed the ISO to be mounted:

```
initrd=boot\initrd root=/dev/sda1 # In _my_ case
initrd=boot\initrd root=/dev/disk/by-label/NIXOS_ISO
initrd=boot\initrd root=LABEL=NIXOS_ISO
```

However, this brings me to a totally different error immediately:

```
switch_root: can't execute '/init': No such file or directory
```

This is followed immediately by kernel panic.
