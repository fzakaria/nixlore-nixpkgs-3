From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nVidia prime results in missing symbols
Date: Sat, 16 May 2020 05:33:11 +0000
Message-ID: <87859.c629591839@nixpkgs.nixlore.dev>
In-Reply-To: <87859@nixpkgs.nixlore.dev>
References: <87859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87859#issuecomment-629591839
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I managed to set it up now with:

```
  environment.systemPackages = [ pkgs.linuxPackages.nvidia_x11 ];
  boot.extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];
  boot.blacklistedKernelModules = [ "nouveau" ];
  services.udev.extraRules = ''
KERNEL=="card*", SUBSYSTEM=="drm", DRIVERS=="nvidia", RUN+="${pkgs.linuxPackages.nvidia_x11.bin}/bin/nvidia-smi"
  '';
  services.xserver.config =
  ''
Section "Device"
  Identifier "iGPU"
  Driver "modesetting"
EndSection

Section "Screen"
  Identifier "iGPU"
  Device "iGPU"
EndSection

Section "Device"
  Identifier "dGPU"
  Driver "nvidia"
EndSection
  '';
  services.xserver.modules = [ pkgs.linuxPackages.nvidia_x11.bin ];
  services.xserver.videoDrivers = [ ];
  services.xserver.serverLayoutSection =
    ''
  Option "AllowNVIDIAGPUScreens"
    '';
  
  hardware.opengl.driSupport32Bit = true;
  hardware.opengl.package = pkgs.linuxPackages.nvidia_x11.out;
  hardware.opengl.package32 = pkgs.linuxPackages.nvidia_x11.lib32;
  hardware.opengl.extraPackages = [ pkgs.mesa_drivers ];
  hardware.opengl.extraPackages32 = [ pkgs.pkgsi686Linux.mesa_drivers ];
}

```
