From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epson es-60W scanner support
Date: Wed, 17 Jul 2019 12:14:06 +0000
Message-ID: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i tried to get the epson es-60W scanner working by adding `epkowa` to my SANE config like this:

```
  hardware.sane.enable = true;
  hardware.sane.extraBackends = [ pkgs.epkowa ];
```

i opened `xscan` and also tried `scanimage -L` and couldn't find the scanner

looks like a different approach is needed

this is what i found when i looked for linux drivers on epson site:

http://support.epson.net/linux/en/imagescanv3.php

it basically says "run `install.sh`" which sounds rather un-nix but i'm not familiar with scanner drivers in general or on linux

this is about how far i got (not very far):

```
 all-in-one = stdenv.mkDerivation rec {
  name = "epson-all-in-one-package";
  version = "3.57.0";

  src = fetchurl {
   url = "https://download2.ebz.epson.net/imagescanv3/ubuntu/latest1/deb/x64/imagescan-bundle-ubuntu-19.04-${version}.x64.deb.tar.gz";
   sha256 = "00bhc7swl6av2xb64z2q6mvqknmhiq7giglvjicwa1pjb8h9jan4";
  };

  installPhase = ''
  set -euo pipefail
  echo "*****"
  ls plugins
  echo "*****"
  '';

  passthru = {
   registrationCommand = ''
   '';
  };
 };
```

i need help to go any further :/

i can use my scanner to test whatever

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64985
