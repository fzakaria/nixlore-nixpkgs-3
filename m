From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Tue, 04 Mar 2025 06:37:20 +0000
Message-ID: <23926.c2696366251@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-2696366251
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Technically not true still. IIRC boot entries remain after a collect-garbage call, though depending on whether your system copies the initrd or symlinks it, it wont affect your boot size at all. Point still stands that boot isnt cleaned up until activation, either via reboot or manually running it
> >
> >
> > Hm, then why does running ` sudo nix-collect-garbage --delete-old` solve the error?
>
> It cant. I'm not sure if youre speaking from personal experience or from what the other uset said but it does not touch boot at all. That command ONLY affects the /nix/store. Actual boot cleanup occurs when the activation script fires, as that contains the actual logic for cleanup

I've run into this again when running `sudo nixos-rebuild switch --flake .`:
```
Traceback (most recent call last):
  File "/nix/store/9wsxp8wwkf561sym930zb07nx1p8cnwj-systemd-boot/bin/systemd-boot", line 431, in <module>
    main()
  File "/nix/store/9wsxp8wwkf561sym930zb07nx1p8cnwj-systemd-boot/bin/systemd-boot", line 414, in main
    install_bootloader(args)
  File "/nix/store/9wsxp8wwkf561sym930zb07nx1p8cnwj-systemd-boot/bin/systemd-boot", line 378, in install_bootloader
    raise e
  File "/nix/store/9wsxp8wwkf561sym930zb07nx1p8cnwj-systemd-boot/bin/systemd-boot", line 367, in install_bootloader
    write_entry(*gen, machine_id, bootspec, current=is_default)
  File "/nix/store/9wsxp8wwkf561sym930zb07nx1p8cnwj-systemd-boot/bin/systemd-boot", line 166, in write_entry
    initrd = copy_from_file(bootspec.initrd)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9wsxp8wwkf561sym930zb07nx1p8cnwj-systemd-boot/bin/systemd-boot", line 157, in copy_from_file
    copy_if_not_exists(store_file_path, f"{BOOT_MOUNT_POINT}{efi_file_path}")
  File "/nix/store/9wsxp8wwkf561sym930zb07nx1p8cnwj-systemd-boot/bin/systemd-boot", line 68, in copy_if_not_exists
    shutil.copyfile(source, dest)
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/shutil.py", line 273, in copyfile
    _fastcopy_sendfile(fsrc, fdst)
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/shutil.py", line 164, in _fastcopy_sendfile
    raise err from None
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/shutil.py", line 150, in _fastcopy_sendfile
    sent = os.sendfile(outfd, infd, offset, blocksize)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 28] No space left on device: '/nix/store/s77640rr4hr0kpc8bq45290pramhvfkj-initrd-linux-6.13.5/initrd' -> '/boot/EFI/nixos/s77640rr4hr0kpc8bq45290pramhvfkj-initrd-linux-6.13.5-initrd.efi'
Failed to install bootloader
warning: error(s) occurred while switching to the new configuration
```
I can confirm that after I run `sudo nix-collect-garbage --delete-old`, the same rebuild command succeeds. So some of your assumptions appear to be incorrect. Or maybe I am running into a separate issue?
