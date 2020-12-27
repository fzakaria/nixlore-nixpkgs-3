From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Sun, 27 Dec 2020 10:36:58 +0000
Message-ID: <15162.c751451253@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-751451253
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 20.09 Live CD images with broadcom drivers:
- [NixOS 20.09 GNOME (1.4 GB)](https://rasen.s3.amazonaws.com/nixos-broadcom-sta/nixos-20.09-gnome-x86_64-linux.iso)
- [NixOS 20.09 Plasma Desktop (1.9 GB)](https://rasen.s3.amazonaws.com/nixos-broadcom-sta/nixos-20.09-plasma5-x86_64-linux.iso)
- [NixOS 20.09 minimal (574 MB)](https://rasen.s3.amazonaws.com/nixos-broadcom-sta/nixos-20.09-minimal-x86_64-linux.iso)

SHA-256
```
-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

5ec34285c21271a595aca13e045b4e7ac28d9756e630df7174dbf66fb79d3f9e  nixos-20.09-gnome-x86_64-linux.iso
e58d457ab5362c53d506312711d7720f93dc1411ab46e0bc08a3e67be85eb0e6  nixos-20.09-minimal-x86_64-linux.iso
5120b44630698de47984b2ee46210663c5e39f22f9de79b7bb655541395748c4  nixos-20.09-plasma5-x86_64-linux.iso
-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEE3PPB2N619bhpsT2i3O97zOswZsMFAl/oXIYACgkQ3O97zOsw
ZsOEtQf/euBoaRehplY4Bizuf6BiIoffJFOKQU6SAF5DCuIBQuNvpTjbZPew2tXG
IvcOde6k6ic/Gi5PhD1uO1WXLBqWQCRT8kJs62uHKFBIo0yj/DDy/0wCXnNKD8kv
z4wymByh22dFT/Ib6FboBzZsYJWTsSlS7F0KgIbHmddzAUaT5ivXj/Kb3wp2WCdf
/buH7fnRILt2ko/0exvFEHQ55KAV4qni9AN52VUCqk2YQ09K7Wn19c7O9aLtWdWI
n+bv9w28QQZwg9nglntPLR3dqHTPyc8Jldr9+h05gW5iM/Ii+uw5YVRKicNhgGyA
wHNjTxSSzWSS4PWq5CUEOxQtx5yPyw==
=Yo3w
-----END PGP SIGNATURE-----
```
How to build images yourself
1. Install Nix (NixOS is not required)
2. Checkout/cherry-pick the patch: https://github.com/rasendubi/nixpkgs/commit/fa004f814f97592d7ef0cdd08a1a4645eb831355
3. cd into nixos directory
4. build the image you want:
    ```
    nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
    nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
    nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix
    ```
5. results are in `./result/iso/` directory

Besides adding broadcom driver _to the live CD itself,_ there are no other differences. To install the system, follow [the manual](https://nixos.org/manual/nixos/stable/index.html#sec-installation) as usual.

**Don't forget to install broadcom drivers into your final system, so it has Wi-Fi, too!** Add the following lines your configuration.nix (or make sure they exist in hardware-configuration.nix):
```
nixpkgs.config.allowUnfree = true;
boot.kernelModules = [ "wl" ];
boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
```
Enjoy!
