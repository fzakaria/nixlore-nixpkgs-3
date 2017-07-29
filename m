From: "code-ape" <code-ape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplip is missing photosmart printers
Date: Sat, 29 Jul 2017 14:21:42 +0000
Message-ID: <27740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27740
X-GitHub-Login: code-ape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the brackets with numbers throughout this issue description refer to the footnotes by number, example: [1]

## Issue description and steps

I have an HP Photosmart 7510 series printer, which has been supported by hplip as of 3.11.10[1] but it isn't part of the installation for Nixos 17.03 (hplip version 3.16.5)[2].

### Add hplip, printing, and avahi to configuration.nix
Install hplip with following lines in `configuration.nix`. 

```nix
{ config, pkgs, ... }:

{
 # ...
  environment.systemPackages = with pkgs; [
    # ...
    # HPLIP
    hplip
  ];

  # Enable the printing
  services.printing.enable = true;
  services.avahi.enable = true;

}
```

### Attempt to run from GUI icon
I'm running the Plasma5 desktop and attempting to run HP Device Manager (which can be launched from a terminal with `hp-toolbox`) crashes with the system tray stuck hanging and eating CPU (you can kill the process to solve this).

### Attempt to run setup wizard by launching from CLI
However I can run `hp-setup` which will launch without crashing, though it fails to run the avahi discovery option for the network printer and you must open therefore open up UDP ports 5353 (mDNS / Bonjour) and 427 (SLP) in your `configuration.nix`. Even with the ports open you must run `hp-setup` as root for it to work. To isolate the problem and remove the network aspect I simply plugged the printer up via its USB connection, though I still had to run `hp-setup` as root for it to find the printer.

### hp-setup, run under root, finds printer but installation is missing drivers for it

Upon running this it identified the printer but couldn't find the appropriate ppd file for it. I verified that there is no ppd file in the package installation for a photosmart 7510 series however the source code for this version of hplip[3] does include it (path `hplip-3.16.5/ppd/hpcups/hp-photosmart_7510_series.ppd.gz`). Thus it appears that somehow this is failing to be installed.

## Closing notes

I am happy to help contribute to fixing this! Though I would appreciate some minor guidance from those who have worked on hplip as I've worked on many things in my career but never with printer drivers.

Thanks,
Ferris

## Reference notes:

1. [http://hplipopensource.com/hplip-web/models/photosmart/photosmart_7510_series.html](http://hplipopensource.com/hplip-web/models/photosmart/photosmart_7510_series.html))
2. [https://github.com/NixOS/nixpkgs/blob/17.03/pkgs/misc/drivers/hplip/default.nix#L13](https://github.com/NixOS/nixpkgs/blob/17.03/pkgs/misc/drivers/hplip/default.nix#L13)
3. [https://sourceforge.net/projects/hplip/files/hplip/3.16.5/](https://sourceforge.net/projects/hplip/files/hplip/3.16.5/)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27740
