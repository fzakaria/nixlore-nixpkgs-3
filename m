From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion when using allowUnfree
Date: Wed, 11 Jul 2018 22:00:39 +0000
Message-ID: <24251.c404324422@nixpkgs.nixlore.dev>
In-Reply-To: <24251@nixpkgs.nixlore.dev>
References: <24251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24251#issuecomment-404324422
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came across this annoying issue:

```
{ config, lib, pkgs, ... }:

lib.mkIf (config.networking.hostName == "Taha-Desktop-Linux") {
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
    timeout = 1;
  };

  # driver + steam
  # services.xserver.videoDrivers = [ "nvidia" ];
  hardware.opengl.driSupport32Bit = true; # 32 bit support for wine or steam
  hardware.pulseaudio.support32Bit = true; # 32 bit support for wine or steam
  environment.systemPackages = with pkgs; [ steam ];
}
```
If I uncomment the `# services.xserver.videoDrivers = [ "nvidia" ];` line, the infinite recursion occurs. It only happens when the `lib.mkIf (config.networking.hostName == "Taha-Desktop-Linux")` if condition is there.
