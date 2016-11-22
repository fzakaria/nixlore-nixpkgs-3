From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brscan4 fails to configure scanner
Date: Tue, 22 Nov 2016 17:23:24 +0000
Message-ID: <20632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20632
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Listing brscan4 as an extra back end for sane is not working.
As far as I can tell brscan4 depends on 'nixos/modules/services/hardware/sane_extra_backends/brscan4.nix' being listed in the modules list.
Currently it's not listed there.

### Steps to reproduce
1. Add brscan4 as an extra back end without configuring the module brscan4.
2. Try to configure the scanner, will not work.
3. Try to scan anyway, just in case something did step 2 for you, will not work.

## Technical details
NixOS: 17.03.git.5711082

## Possible fix
Add the module into the modules list, tried it locally and I can scan.
But the author might have intended it to be used differently ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20632
