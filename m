From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan4 fails to configure scanner
Date: Fri, 02 Dec 2016 05:39:36 +0000
Message-ID: <20632.c264377930@nixpkgs.nixlore.dev>
In-Reply-To: <20632@nixpkgs.nixlore.dev>
References: <20632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20632#issuecomment-264377930
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the delay. Here's how it was originally intended to be used, in this instance with a networked device:

~~~
{ config, pkgs, ... }:
{
  imports =
    [
      <nixpkgs/nixos/modules/services/hardware/sane_extra_backends/brscan4.nix>
    ];
  hardware.sane = {
    enable = true;

    brscan4.enable = true;

    brscan4.netDevices = {
      livingRoom = { model = "MFC-7860DW"; nodename = "BRW0080927AFBCE"; };
    };
  };
}
~~~

If usb plugged, you would no longer need the `.netDevices` directive.

The reason why it fails without the module is because the driver and companion utilities were shipped only as compiled binaries which depends on a bunch of `/etc` configuration files (as installed by `nixos/modules/services/hardware/sane_extra_backends/brscan4_etc_files.nix:` under the nix store and then by the `nixos/modules/services/hardware/sane_extra_backends/brscan4.nix` service directly under `/etc` were they are expected by the driver).

The `*.exe` binaries (e.g.: brsaneconfig4) are patched using `pkgs/applications/graphics/sane/backends/brscan4/preload.c`, however, the driver itself being a `*.so` (not a final executable), it is not possible to patch it in this way (it would requires all the `*.exe` which links to the driver to be patched as well, which is a pretty impossible task). Hence the need for a service to perform this setup.

You could however if you wanted perform the same mutations as performed by `nixos/modules/services/hardware/sane_extra_backends/brscan4_etc_files.nix` to get all the required file at their expected places under `/etc` and everything would work as expected. However, you would no longer have a declarative OS.

Arguing for the module to be added to the default module list was not attempted as I wasn't sure if
it was to be used at large. If you can bring it in, I'm 100% for it. Any argument against this move anyone?
