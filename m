From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS: PPD version is not compatible with Gutenprint
Date: Mon, 14 Aug 2017 20:33:32 +0000
Message-ID: <28273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28273
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading to ef026e02fcaa92323be875d8c7146b0b86e31880 I got the following error:
> "The PPD version (5.2.11) is not compatible with Gutenprint 5.2.13. Please run `/nix/store/7762kpyhfkcgmr3q81v1bbyy0bjhym80-gutenprint-5.2.13/sbin/cups-genppdupdate' as administrator." - http://localhost:631/jobs/

This was preventing me from printing anything with manual interaction. Executing the following command fixed it:
```bash
# /nix/store/7762kpyhfkcgmr3q81v1bbyy0bjhym80-gutenprint-5.2.13/sbin/cups-genppdupdate -p /etc/cups/ppd
Updated /etc/cups/ppd/XYZ.ppd using gutenprint.5.2://hp-lj_4350/expert
Updated 1 PPD file, 1 skipped. 
```

It seems like CUPS is keeping a copy of the old PPD file in `/etc/cups/ppd` and we don't automatically update these files (e.g. with the command above). Is this something we could fix or am I using CUPS in an unintended way (I'm not really familiar with CUPS...)?

I assume this error was caused by #27867, but that commit should be fine and don't cause any problems if we could somehow trigger an update of these PPD files.

### Steps to reproduce

Unconfirmed:
- Build 4f66c0cf21613301f0932b93ee885cab7f933fa7
- Add a printer via `http://localhost:631/admin` and use a PPD file from `Gutenprint v5.2.11` (in my case `HP LaserJet 4350 - CUPS+Gutenprint v5.2.13`)
- Optional: Try sending a job to the printer.
- Build 30f96ed2ba2bd78dd46d49177fad63097b41e60a
- Try sending a job to the printer.

My config:
```nix
  services = {
    printing = {
      enable = true;
      drivers = with pkgs; [ gutenprint hplip ];
    };
  };
```

cc @edolstra  @abbradar @cillianderoiste (CUPS & Gutenprint contributors)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28273
