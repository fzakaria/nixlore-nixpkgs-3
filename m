From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Sun, 16 Feb 2020 11:17:19 +0000
Message-ID: <79707.c586694413@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-586694413
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am (finally) able to reproduce this issue with the following configuration in a QEMU VM:

```.nix
{ ... }:

{
  imports = [ ./nixos/tests/common/user-account.nix ];
  services.xserver.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.displayManager.defaultSession = "plasma5";
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.displayManager.sddm.autoLogin = {
    enable = true;
    user = "alice";
  };
  hardware.pulseaudio.enable = true;
  virtualisation.memorySize = 1024;
}
```

I have checked that `/run/current-system/sw/share/kservices5/desktop.protocol` exists; missing this file is the most obvious way this could go wrong.
