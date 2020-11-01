From: "mwilsoncoding" <mwilsoncoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utsushi fails to scan with ES-60W
Date: Sun, 01 Nov 2020 22:53:41 +0000
Message-ID: <71070.c720164580@nixpkgs.nixlore.dev>
In-Reply-To: <71070@nixpkgs.nixlore.dev>
References: <71070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71070#issuecomment-720164580
X-GitHub-Login: mwilsoncoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the same happens with my Epson DS-40. It's quite a frustrating error because it reads the entirety of the scan and then sigterms at EOF.

At the moment, I'm only using `scanimage` to perform scans and the device is plugged in via usb.

The closest thing I've found to an explanation is [this thread](https://alioth-lists.debian.net/pipermail/sane-devel/2001-December/001346.html)- from 2001...

I'll try a non-utsushi scanner in the near future if I can find one.

Relevant parts of my nix config:
```
# it's a flake
inputs.nixpkgs.url = github:NixOS/nixpkgs/1dc37370c489b610f8b91d7fdd40633163ffbafd; # <- pinned nixpkgs
inputs.darp6.url = github:mwilsoncoding/darp6/dca263e47a5a3d41cef8b5be09c5bafbf63aff52 # <- system76 darter pro 6 base config

outputs = { self, nixpkgs, darp6 }: {
  nixosConfigurations.nixtop = nixpkgs.lib.nixosSystem {
    ...
    hardware.sane.enable = true;
    hardware.sane.extraBackends = [ pkgs.utsushi ];
    services.udev.packages = [ pkgs.utsushi ... ];
    ...
}
```
