From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] epson-escpr: init at version 1.6.3
Date: Mon, 08 Feb 2016 15:41:08 +0000
Message-ID: <12875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12875
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package implements a support for a series of Epson inkjet printers listed at http://www.openprinting.org/driver/epson-escpr/ . 
It makes use of ESC/P-R Driver (generic driver) and the patch adjusts a couple of environment variables in the original Debian oriented configure script to make it compatible with NixOS:

```
CUPS_FILTER_DIR="${prefix}/lib/cups/filter"
CUPS_PPD_DIR="${prefix}/share/cups/model"
```

The corresponding explanation can be found at [NixOS-files](https://github.com/artuuge/NixOS-files). One can configure printing in `/etc/nixos/configuration.nix` as follows: 

``` nix
{
  services.printing = {
    enable = true;
    drivers = [ pkgs.epson-escpr ];
  };
}
```

After rebuilding the system one should be able to find a list of Epson printers via the CUPS page in a browser.

The package has been tested with Epson WorkForce WF-3620 printer:
- Open `http://localhost:631` in Firefox.
- Add a printer selecting a connection: `socket://ip-address-of-the-printer:9100`
- Find a driver in the list of Epson models:
  `EPSON WF-3620 Series , Epson Inkjet Printer Driver (ESC/P-R) for Linux (color, 2-sided printing)`
- Print a two-sided colored test page on A4.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12875
base-commit: 37d67b0cdfbf6ce6cb57a4ada70e715275c0410f
