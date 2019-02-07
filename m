From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Manual is wrong. How to install?
Date: Thu, 07 Feb 2019 04:17:07 +0000
Message-ID: <55332.c461282853@nixpkgs.nixlore.dev>
In-Reply-To: <55332@nixpkgs.nixlore.dev>
References: <55332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55332#issuecomment-461282853
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you need:
> 
> ```
> boot.loader.grub.devices = [ "/dev/nvme0n1" ];
> boot.loader.grub.efiSupport = true;
> ```

OK I tried this and got:
```
[root@nixos:~]# nixos-install
building the configuration in /mnt/etc/nixos/configuration.nix...
[3 built, 3 copied (27.8 MiB), 0.0 MiB DL]
copying channel...
installing the boot loader...
setting up /etc...
updating GRUB 2 menu...
mktemp: failed to create directory via template ‘/tmp/os-prober.XXXXXX’: No such file or directory
grub-probe: error: cannot find a GRUB drive for /dev/sda1.  Check your device.map.
installing the GRUB 2 boot loader on /dev/nvme0n1...
Installing for i386-pc platform.
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: warning: this GPT partition label contains no BIOS Boot Partition; embedding won't be possible.
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: warning: Embedding is not possible.  GRUB can only be installed in this setup by using blocklists.  However, blocklists are UNRELIABLE and their use is discouraged..
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: error: will not proceed with blocklists.
/nix/store/qn1321bzrc0v9pzyznmhw0zvj8p8dnyi-install-grub.pl: installation of GRUB on /dev/nvme0n1 failed
```
I have to mention, I have the OS prober activated in the config file:
```
boot.loader.grub.useOSProber = true;
```
I tried disabling the OS prober and got no improvement:
```
[root@nixos:~]# nixos-install                        
building the configuration in /mnt/etc/nixos/configuration.nix...
[3 built]
copying channel...
installing the boot loader...
setting up /etc...
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/nvme0n1...
Installing for i386-pc platform.
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: warning: this GPT partition label contains no BIOS Boot Partition; embedding won't be possible.
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: warning: Embedding is not possible.  GRUB can only be installed in this setup by using blocklists.  However, blocklists are UNRELIABLE and their use is discouraged..
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: error: will not proceed with blocklists.
/nix/store/qn1321bzrc0v9pzyznmhw0zvj8p8dnyi-install-grub.pl: installation of GRUB on /dev/nvme0n1 failed
```
