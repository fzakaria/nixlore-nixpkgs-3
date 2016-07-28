From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDE - systemsettings fails to show "Workspace theme" due to missing QTQuickControls dependency
Date: Thu, 28 Jul 2016 01:53:44 +0000
Message-ID: <17235.c235775890@nixpkgs.nixlore.dev>
In-Reply-To: <17235@nixpkgs.nixlore.dev>
References: <17235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17235#issuecomment-235775890
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just also reproduced it in a VM with the following minimal-ish configuration:

``` nix
{ pkgs, ... }:

{
  users.users.scott = {
    isNormalUser = true;
    password = "1";
    extraGroups = [ "wheel" ];
  };

  services.xserver = {
    enable = true;
    displayManager.sddm.enable = true;
    desktopManager.kde5.enable = true;
  };

  environment.systemPackages = [ pkgs.kde5.konsole ];
}
```

(Built with `env NIXOS_CONFIG=$PWD/kde5-issue.nix nixos-rebuild build-vm`, ran with `env QEMU_OPTS="-m 1024" ./result/bin/run-nixos-vm`.)

Going into KDE5's System Settings in the VM, I found subsections such as [Workspace Theme > Look and Feel](https://cloud.githubusercontent.com/assets/26806/17198407/961610fe-543a-11e6-81b7-156e42ee4b78.png), [Workspace Theme > Desktop Theme](https://cloud.githubusercontent.com/assets/26806/17198420/af50ef4e-543a-11e6-8697-3d02deb94389.png), and the inner part of [Application Style > Window Decorations](https://cloud.githubusercontent.com/assets/26806/17198432/c7325f8a-543a-11e6-91cd-67c378948d0a.png) were entirely empty.

Finally, running the command from the OP in Konsole (NB: this takes quite a while to execute inside the VM):

![image](https://cloud.githubusercontent.com/assets/26806/17198581/1c8f9000-543c-11e6-82db-d63975f077fd.png)
