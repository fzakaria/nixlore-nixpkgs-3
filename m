From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 15 Sep 2019 09:16:20 +0000
Message-ID: <68265.c531549098@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-531549098
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* the only thing I did to get X11 booting was set `services.xserver.videoDrivers = [ "modesetting" ];`. I'll try to see if I can use the sdcard builder for a minimal graphical boot. Issues with the rpi foundation drivers are that a lot of their work is 32-bit only -- fortunately it does seem like the hardware has some level of upstream support. I got some level of `openGLES` by doing the following:

```nix
{ pkgs, ... }:

{
  hardware.opengl = {
    enable = true;
    setLdLibraryPath = true;
    package = pkgs.mesa_drivers;
  };
  boot.loader.raspberryPi.firmwareConfig = ''
    dtoverlay=vc4-fkms-v3d
    gpu_mem=192
  '';
}
```
