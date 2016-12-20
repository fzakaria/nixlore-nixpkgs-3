From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build NixOS image on master
Date: Tue, 20 Dec 2016 03:46:00 +0000
Message-ID: <21294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21294
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried making a small NixOS image with this configuration.nix:

```nix
{ pkgs, lib, modulesPath, config, ... }:

{
  imports = [ "${modulesPath}/profiles/minimal.nix" ];
  environment.systemPackages = lib.mkForce [];

  fileSystems."/" = {
    device     = "/dev/disk/by-label/nixos";
    autoResize = true;
  };

  boot.loader.grub.device = "/dev/sda";

  system.build.image = import "${pkgs.path}/nixos/lib/make-disk-image.nix" {
    name = "test";
    inherit pkgs lib config;
    partitioned = true;
    diskSize = 1024;   
  };
}
```

I then built the image with:

```
$ nix-build $PATH_TO_NIXPKGS/nixos -A config.system.build.image --argstr configuration $PWD/configuration.nix
warning: dumping very large path (> 256 MiB); this may run out of memory
these derivations will be built:
  /nix/store/cdq3cxi5vq4dx3smc4myf3hlqcs2ggj7-test.drv
building path(s) ‘/nix/store/2km7ig7xsgbwcbfr99ankib7bj7amp8j-test’
Formatting '/nix/store/2km7ig7xsgbwcbfr99ankib7bj7amp8j-test/nixos.img', fmt=raw size=1073741824
WARNING: Image format was not specified for '/nix/store/2km7ig7xsgbwcbfr99ankib7bj7amp8j-test/nixos.img' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
loading kernel modules...
[   21.593613] INFO: rcu_sched detected stalls on CPUs/tasks:
[   21.595838] 	(detected by 0, t=21002 jiffies, g=-261, c=-262, q=0)
[   21.598205] All QSes seen, last rcu_sched kthread activity 21002 (4294688617-4294667615), jiffies_till_next_fqs=3, root ->qsmask 0x0
[   21.605626] rcu_sched kthread starved for 21002 jiffies! g18446744073709551355 c18446744073709551354 f0x2 s3 ->state=0x0
[   84.598615] INFO: rcu_sched detected stalls on CPUs/tasks:
[   84.602408] 	(detected by 0, t=84007 jiffies, g=-261, c=-262, q=0)
[   84.604393] All QSes seen, last rcu_sched kthread activity 84007 (4294751622-4294667615), jiffies_till_next_fqs=3, root ->qsmask 0x0
[   84.608441] rcu_sched kthread starved for 84007 jiffies! g18446744073709551355 c18446744073709551354 f0x2 s3 ->state=0x0
...
```

It just hangs and repeatedly tells me that the kthread is starved.

This is on nixpkgs f3b65f67d98a2e67c739d4b76b3340eda1dd06f4.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21294
