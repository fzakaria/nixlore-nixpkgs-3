From: "roxma" <roxma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron does not execute /etc/crontab
Date: Sun, 13 Nov 2016 02:23:49 +0000
Message-ID: <15373.c260162273@nixpkgs.nixlore.dev>
In-Reply-To: <15373@nixpkgs.nixlore.dev>
References: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373#issuecomment-260162273
X-GitHub-Login: roxma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here.

## Reproducing steps:

Follow the instructions [here](https://nixos.org/wiki/Installing_NixOS_in_a_VirtualBox_guest) to do a Minimal Install (For Servers)

``` nix
{ config, pkgs, ...} :
{
  boot.loader.grub.device = "/dev/sda";

  # Enable virtualbox guest additions
  virtualisation.virtualbox.guest.enable = true;

  # Enable the sshd daemon so you can ssh
  # into the 
  services.openssh.enable = true;

  fileSystems = [
    { mountPoint = "/";
      label = "nixos";
    }
  ];
}
```

install, shutdown, remove .iso installer, boot the server.

Then change the configuration into:

``` nix
{ config, pkgs, ...} :
{
  boot.loader.grub.device = "/dev/sda";

  # Enable virtualbox guest additions
  virtualisation.virtualbox.guest.enable = true;

  # Enable the sshd daemon so you can ssh
  # into the 
  services.openssh.enable = true;
  services.cron.enable = true;
  services.cron.systemCronJobs = [
    "* * * * * echo echo Hello world > /tmp/cronout"
  ];
  fileSystems = [
    { mountPoint = "/";
      label = "nixos";
    }
  ];
}
```

apply the new config

```
nixos-rebuild switch
reboot
```

## Results:

Wait a few minutes after the reboot.

```
[root@nixos:/]# systemctl status cron
● cron.service - Cron Daemon
   Loaded: loaded (/nix/store/pb8nbbfl5khaql4qp5k04ndks02f0fxq-unit-cron.service/cron.service; bad; vendor preset: enabled)
   Active: active (running) since Sun 2016-11-13 02:25:06 UTC; 1min 37s left
  Process: 505 ExecStartPre=/nix/store/8xabcn2f9pq9n7lxvfyffmfq17dzpibg-unit-script/bin/cron-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 544 (cron)
    Tasks: 1 (limit: 4915)
   CGroup: /system.slice/cron.service
           └─544 /nix/store/da425yixg567w33knnd8w6mxzkc71kzf-cron-4.1/bin/cron -n

Nov 13 02:25:06 nixos systemd[1]: Starting Cron Daemon...
Nov 13 02:25:06 nixos systemd[1]: Started Cron Daemon.

[root@nixos:/]# cat /etc/crontab 
SHELL=/nix/store/28wl3f34vfjpw0y5809bgr6382wqdscf-bash-4.3-p48/bin/bash
PATH=/nix/store/q2caan69wn30vd5bmlgicvvql0rpfr5c-system-path/bin:/nix/store/q2caan69wn30vd5bmlgicvvql0rpfr5c-system-path/sbin

NIX_CONF_DIR=/etc/nix
* * * * * echo echo Hello world > /tmp/cronout


[root@nixos:/]# ls /tmp/
ca-cert.crt  root

```
