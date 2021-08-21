From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Sat, 21 Aug 2021 17:31:33 +0000
Message-ID: <10726.c903149425@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-903149425
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this once more, I think although KUP's idea is sound the implementation is not worth emulating. The paper mentions that KUP requires "injecting code into the kernel binary image". But doing vanilla CRIU, there is now a page on [live migration](https://criu.org/Live_migration). Doing a live update should be very similar, replace copying with [kexec](https://wiki.archlinux.org/title/Kexec)[(8)](https://man7.org/linux/man-pages/man8/kexec.8.html), something like:
```bash
criu dump --tree 1 --images-dir /var/live-update-tmp
kexec -f /efi/nixos/<hash>-linux-5.10.44-bzImage.efi --initrd=/efi/nixos/<hash>-initrd-linux-5.10.44-initrd.efi --command-line="init=/nix/store/<hash>-nixos-system-nixos-<id>/init -- restore-images-dir=/var/live-update-tmp"
```
We deliberately don't run any systemd shutdown stuff, because this is an update, not a reboot.
Then the init script sees the `restore-images-dir` parameter and runs:
```bash
criu restore --images-dir /var/live-update-tmp
```
Then assuming all went well, we're running the new kernel with the old processes. All we need to do next is activate the new configuration, like running `nixos-rebuild switch`.

So now the next step is to patch the init scripts and boot up a Linux VM to see if this approach actually works. The two failure modes I can think of are that CRIU gets stuck somewhere, or that it's too slow to be usable.
