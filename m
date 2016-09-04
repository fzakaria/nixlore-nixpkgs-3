From: "loskutov" <loskutov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway and wlc versions are not compatible
Date: Sun, 04 Sep 2016 19:51:32 +0000
Message-ID: <18299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18299
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to build sway, it fails because wlc changed the API (https://github.com/Cloudef/wlc/commit/e9d8e985202ecd3e6219252b75553204b41541c5) that sway relies on.
### Steps to reproduce

Install sway from the nixpkgs master. It will fail with the following error message:
`/tmp/nix-build-sway-0.8.drv-0/sway-0.8-src/sway/config.c:868:3: error: too few arguments to function 'wlc_output_set_resolution'
   wlc_output_set_resolution(output->handle, &new_size);`
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  - nixos-16.09pre90254.6b20d5b
- Nix version: (run `nix-env --version`)
  - nix-env (Nix) 1.11.3
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  - 17.03.git.d408070

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18299
