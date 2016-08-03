From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnucash gnucash-2.4.15
Date: Wed, 03 Aug 2016 01:35:44 +0000
Message-ID: <17465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17465
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gnucash-2.4.15 does not work out of the box
### Steps to reproduce

I just did a fresh install of NixOS and installed GnuCash with `nix-env -i gnucash`. It installed fine, but I had to walk through a wizard to configure `~/.gconf-path`. After walking through the wizard, the dialog would just hang. Running in a terminal emulator showed that it couldn't connect to gconf. Installing `gconf-3.2.6` solved that issue. After that, the splash screen would only get as far as "Checking Finance::Quote" and then hang. Running `strace -ff gnucash` produced tons of output, but there seemed to be mentions of missing perl protocol https stuff. Installing `perl-LWP-Protocol-https-6.04` solved that issue and GnuCash then started fine.
## Technical details
- System: 16.03.1083.d745044 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.1083.d745044"

Maintainers
@peti, @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17465
