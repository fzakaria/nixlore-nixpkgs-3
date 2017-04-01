From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Emacs packages got broken with 17.03
Date: Sat, 01 Apr 2017 19:41:22 +0000
Message-ID: <24540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24540
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hi.
Some Emacs packages which were ok at 16.09 got broken with 17.03

### Steps to reproduce

- Adding `zerodark-theme` leads to `output path ‘/nix/store/s2id04jc7lrhnilsc9vgi8i1p1003jxy-font-lock+.el’ has sha256 hash ‘0iajkgh0n3pbrwwxx9rmrrwz8dw2m7jsp4mggnhq7zsb20ighs30’ when ‘0ffs2c7gyhfa2mskdh7a1yp0na99kk282zm4zn56ljp55rrnnnh0’ was expected` error
- If I activate `ergoemacs-mode`, Emacs shows the error `Opening output file: No such file or directory, /home/gnidorah/.emacs.d/ergoemacs-extras/ergoemacs-global-25-1-1-x86-64-unknown-linux-gnu.el.gz`. It doesn't matter whether it was installed from `melpaStablePackages` or `melpaPackages`. One from `elpaPackages` loads but produces a warning `Invalid slot name: #<ergoemacs-theme-component-map-list ergoemacs-theme-component-map-list>, standard`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24540
