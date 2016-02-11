From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox/unfree ATI drivers: Segementation fault
Date: Thu, 11 Feb 2016 22:34:53 +0000
Message-ID: <12893.c183087127@nixpkgs.nixlore.dev>
In-Reply-To: <12893@nixpkgs.nixlore.dev>
References: <12893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12893#issuecomment-183087127
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check that you have:

```
boot.kernelPackages = pkgs.linuxPackages_4_1;
  environment.systemPackages = with pkgs; [
    dropbox
    glxinfo
  ];
  services.xserver.videoDrivers = [ "ati_unfree" ];
  hardware.opengl.driSupport32Bit = true;

```

set in configuration.nix. I tested here and dropbox launches fine.

Alternatively, if direct rendering still shows as no after you have checked the above (probably rebuild boot too if anything was missing) powered off the machine, powered it back on, your card may not support ati_unfree and needs amdgpu instead.
