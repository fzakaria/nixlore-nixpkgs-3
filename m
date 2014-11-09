From: "gabriel-laddel" <gabriel-laddel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS manual has incorrect information regarding the configuration of the GRUB bootloader image
Date: Sun, 09 Nov 2014 12:47:11 +0000
Message-ID: <4911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4911
X-GitHub-Login: gabriel-laddel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[from the manual](http://nixos.org/nixos/manual/#opt-boot.loader.grub.splashImage)
```
boot.loader.grub.splashImage

Background image used for GRUB. It must be a 640x480, 14-colour image in XPM format, optionally compressed with gzip or bzip2. Set to null to run GRUB in text mode.

    Example:

    ./my-background.png

    Declared by:
    <nixpkgs/nixos/modules/system/boot/loader/grub/grub.nix>
```
from the [GRUB manual](http://www.gnu.org/software/grub/manual/grub.html)
```
‘GRUB_BACKGROUND’

    Set a background image for use with the ‘gfxterm’ graphical terminal. The value of this option must be a file readable by GRUB at boot time, and it must end with .png, .tga, .jpg, or .jpeg. The image will be scaled if necessary to fit the screen.
```
I've tried both methods. The NixOS manual is wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4911
