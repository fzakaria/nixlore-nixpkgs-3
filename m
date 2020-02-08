From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux is broken
Date: Sat, 08 Feb 2020 00:44:07 +0000
Message-ID: <79304.c583676521@nixpkgs.nixlore.dev>
In-Reply-To: <79304@nixpkgs.nixlore.dev>
References: <79304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79304#issuecomment-583676521
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Core of the issue seems to be this:
```
vm-test-run-installer-simpleUefiSystemdBoot> machine: must succeed: nixos-install < /dev/null >&2
vm-test-run-installer-simpleUefiSystemdBoot> machine# > > > > > > > > > > > > > > > > > > > > > > > > > building the configuration in /mnt/etc/nixos/configuration.nix...
vm-test-run-installer-simpleUefiSystemdBoot> [0/286 built, 1/59/304 copied (63.8/937.5 MiB)] copying db-5.3.28 from local[   28.268765] nscd[864]: 864 checking for monitored file `/etc/netgroup': No such file or directory
vm-test-run-installer-simpleUefiSystemdBoot> [201 built, 318 copied (945.3 MiB)]B)] building nixos-system-nixos-20.03.git.df87e37it.df87e37med by relative paths in udev rules exist in /nix/store/8705j9qncplrgd7njqj5gw2d3bjrp21r-systemd-243.4/lib/udev... OKraid-creating.rules'n1iwxvv5l9k-udev-rules/95-dm-notify.rules'les'
vm-test-run-installer-simpleUefiSystemdBoot> machine# copying channel...
vm-test-run-installer-simpleUefiSystemdBoot> machine# installing the boot loader...
vm-test-run-installer-simpleUefiSystemdBoot> machine# setting up /etc...
vm-test-run-installer-simpleUefiSystemdBoot> Initializing machine ID from random generator.
vm-test-run-installer-simpleUefiSystemdBoot> machine# Failed to open file system "/dev/block/253:1": No such file or directory
vm-test-run-installer-simpleUefiSystemdBoot> machine# Traceback (most recent call last):
vm-test-run-installer-simpleUefiSystemdBoot> machine#   File "/nix/store/h8csrdkrs25rig4sp4rxxw960xwidnq2-systemd-boot-builder.py", line 240, in <module>
vm-test-run-installer-simpleUefiSystemdBoot> machine#     main()
vm-test-run-installer-simpleUefiSystemdBoot> machine#   File "/nix/store/h8csrdkrs25rig4sp4rxxw960xwidnq2-systemd-boot-builder.py", line 199, in main
vm-test-run-installer-simpleUefiSystemdBoot> machine#     subprocess.check_call(["/nix/store/8705j9qncplrgd7njqj5gw2d3bjrp21r-systemd-243.4/bin/bootctl", "--path=/boot", "--no-variables", "install"])
vm-test-run-installer-simpleUefiSystemdBoot> machine#   File "/nix/store/dkm6jsa0apc7vlpdkslpvsxw1qr7kxh2-python3-3.7.6/lib/python3.7/subprocess.py", line 363, in check_call
vm-test-run-installer-simpleUefiSystemdBoot> machine#     raise CalledProcessError(retcode, cmd)
vm-test-run-installer-simpleUefiSystemdBoot> machine# subprocess.CalledProcessError: Command '['/nix/store/8705j9qncplrgd7njqj5gw2d3bjrp21r-systemd-243.4/bin/bootctl', '--path=/boot', '--no-variables', 'install']' returned non-zero exit status 1.
vm-test-run-installer-simpleUefiSystemdBoot> machine: exit status 1
vm-test-run-installer-simpleUefiSystemdBoot> machine: output:
vm-test-run-installer-simpleUefiSystemdBoot> (273.58 seconds)
vm-test-run-installer-simpleUefiSystemdBoot> error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
vm-test-run-installer-simpleUefiSystemdBoot> (286.62 seconds)
vm-test-run-installer-simpleUefiSystemdBoot> command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
vm-test-run-installer-simpleUefiSystemdBoot> cleaning up
vm-test-run-installer-simpleUefiSystemdBoot> killing machine (pid 9)
vm-test-run-installer-simpleUefiSystemdBoot> (0.00 seconds)
vm-test-run-installer-simpleUefiSystemdBoot> vde_switch: EOF on stdin, cleaning up and exiting
vm-test-run-installer-simpleUefiSystemdBoot> vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```
