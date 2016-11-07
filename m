From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rstudio is lacking a desktop file
Date: Mon, 07 Nov 2016 03:46:52 +0000
Message-ID: <20230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20230
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
No `.desktop` file is provided by Rstudio so system menus in KDE (and presumably any DE) don't show it.

### Steps to reproduce
```bash
$ nix-env -iA nixos.rstudio
# <snipped>
$ realpath $(which rstudio)
/nix/store/bdhyydlm7b2ky8dlm2j9h7zl3ragjvkw-RStudio-0.98.110/bin/rstudio
$ find /nix/store/bdhyydlm7b2ky8dlm2j9h7zl3ragjvkw-RStudio-0.98.110 | grep desktop
$ # nothing found
```
## Technical details

* System: `16.09.877.5b08a40 (Flounder)`
* Nix version: (run `nix-env (Nix) 1.11.4`)
* Nixpkgs version: (run `"16.09.877.5b08a40"`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20230
