From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Install NixOs from another OS: Failed to move "/boot/loader/loader.conf" into place: Operation not permitted
Date: Wed, 05 Sep 2018 12:59:49 +0000
Message-ID: <46098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46098
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to install NixOs using a Xubuntu 16.04 live USB following the instructions here : https://nixos.org/nixos/manual/index.html#sec-installing-from-other-distro. The install fails with:

 ```
$ sudo PATH="$PATH" NIX_PATH="$NIX_PATH" `which nixos-install` --root /mnt
building the configuration in /mnt/etc/nixos/configuration.nix...
[196 built, 841 copied (3363.1 MiB), 0.8 MiB DL]
installing the boot loader...
setting up /etc...
Initializing machine ID from random generator.
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LANG = "fr_FR.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
Copied "/nix/store/3hmpbbcv1db42m9g34c9g4q6qinw50x4-systemd-237/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/3hmpbbcv1db42m9g34c9g4q6qinw50x4-systemd-237/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Failed to move "/boot/loader/loader.conf" into place: Operation not permitted
Traceback (most recent call last):
  File "/nix/store/4svrqgsk67dhwmlj0jqphf4yj1v0yysq-systemd-boot-builder.py", line 210, in <module>
    main()
  File "/nix/store/4svrqgsk67dhwmlj0jqphf4yj1v0yysq-systemd-boot-builder.py", line 185, in main
    subprocess.check_call(["/nix/store/3hmpbbcv1db42m9g34c9g4q6qinw50x4-systemd-237/bin/bootctl", "--path=/boot", "install"])
  File "/nix/store/i1hh6prcyfqd066jdh4zwqfs58mqhdfw-python3-3.6.6/lib/python3.6/subprocess.py", line 291, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/3hmpbbcv1db42m9g34c9g4q6qinw50x4-systemd-237/bin/bootctl', '--path=/boot', 'install']' returned non-zero exit status 1.
```
### Steps to reproduce

 First, boot Xubuntu 16.04 liveUSB. Then I mounted the system partition on `/mnt/`, the efi partition (`/dev/sda1`) on `/mnt/boot/`, the home partition in `/mnt/home/, and then I followed all the instructions here : https://nixos.org/nixos/manual/index.html#sec-installing-from-other-distro . Note that my `configuration.nix` contains the following boot-related lines:
```
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub.useOSProber = true;
```
Then, I ran the above command: `sudo PATH="$PATH" NIX_PATH="$NIX_PATH" `which nixos-install` --root /mnt` that fails with the above error.

For the complete log of all commands I typed as well as the content of the configuration files, please see: [log.txt](https://github.com/NixOS/nixpkgs/files/2352830/log.txt).

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-31-generic, Ubuntu, 16.04.1 LTS (Xenial Xerus)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1`
 - channels(xubuntu): `"nixpkgs-18.03.133188.8b92a4e6004"`
 - nixpkgs: `/home/xubuntu/.nix-defexpr/channels/nixpkgs`
```
Thanks for the good job!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46098
