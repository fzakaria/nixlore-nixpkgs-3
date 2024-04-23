From: "gotjoshua" <gotjoshua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp server missing KDE option
Date: Tue, 23 Apr 2024 18:15:03 +0000
Message-ID: <57717.c2073081317@nixpkgs.nixlore.dev>
In-Reply-To: <57717@nixpkgs.nixlore.dev>
References: <57717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57717#issuecomment-2073081317
X-GitHub-Login: gotjoshua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i wanted to run gnome when i login locally, and plasma for xrdp, needed this tweek:

```
#  services.xserver.displayManager.sddm.enable = true;
services.xserver.displayManager.gdm.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
programs.ssh.askPassword = lib.mkForce "${pkgs.plasma5Packages.ksshaskpass.out}/bin/ksshaskpass";
```
chose the plasma askpass [based on this comment](https://discourse.nixos.org/t/have-gnome-plasma-at-the-same-time/40991/2) on nixOS forums
