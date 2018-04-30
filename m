From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Mon, 30 Apr 2018 15:07:36 +0000
Message-ID: <39386.c385427627@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-385427627
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread

> What is the user the fwupd process is running as? I couldn't find the service file where that is defined and I'm not that familiar with systemd. Or should it run as root? In that case it is strange that it can't write as root has rwx permissions.

It is running as root, which is the default value, see `User=` under [`systemd.exec(5)`](http://manpages.ubuntu.com/manpages/artful/en/man5/systemd.exec.5.html).

> 1. The EFI files need manual installation, i.e. copying from the fwupdate package. Would it be a good idea to handle those by services.fwupd as well, maybe as a separate option?

We should probaly add `boot.loader.efi.applications` option, that would be used by the `systemd-boot-builder.py` script to copy EFI applications from packages. (cc @shlevy) fwupd module would then contain `boot.loader.efi.applicationPackages = [ pkgs.fwupdate ]`.

> 2. After installing those files `nixos-rebuild switch` fails with
> ```
> Traceback (most recent call last):
>   File "/nix/store/ss74k40cj1ydgn6pnfyzh0wms9czr4zc-systemd-boot-builder.py", line 210, in <module>
>     main()
>   File "/nix/store/ss74k40cj1ydgn6pnfyzh0wms9czr4zc-systemd-boot-builder.py", line 195, in main
>     remove_old_entries(gens)
>   File "/nix/store/ss74k40cj1ydgn6pnfyzh0wms9czr4zc-systemd-boot-builder.py", line 148, in remove_old_entries
>     os.unlink(path)
> IsADirectoryError: [Errno 21] Is a directory: '/boot/efi/nixos/fw'
> warning: error(s) occurred while switching to the new configuration
> ```
> Any idea how to 'ignore' those paths? Or do we need to adjust the systemd-boot-builder.py script?

The script does not really expect any foreign files. All files under `/boot/efi/nixos` in each of packages listed in the `applications` option would need to be added to the [`known_paths`](https://github.com/NixOS/nixpkgs/blob/cf994a3d3d14272f624e20d1c3c64f86a27904a1/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L131) whitelist; the [clean-up](https://github.com/NixOS/nixpkgs/blob/cf994a3d3d14272f624e20d1c3c64f86a27904a1/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L148), then, would need to call [`shutil.rmtree`](https://docs.python.org/3.6/library/shutil.html#shutil.rmtree) for directories. File conflicts between different application packages should be also handled.

@superm1

> the EFI files are supposed to be installed by the "fwupdate" package today at package install time. Not sure if NixOS is separating those from fwupd or not.

We do not really do anything during install time, other that adding files to the Nix store. If we somehow want to modify the system, it needs to be done during system generation building.
