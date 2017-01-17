From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion: expose man pages of temporarily installed (nix-shell) packages
Date: Tue, 17 Jan 2017 07:03:58 +0000
Message-ID: <21946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21946
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I sometimes use `nix-shell` to test out a package. This way my profile isn't cluttered. Today I noticed that man pages of such packages isn't available.

nix-shell is also used to setup development environments. Surly it's desirable to have access to the dependencies' man pages there?

It seems like it wouldn't be to hard to build `MANPATH` in `./pkgs/stdenv/generic/setup.sh` similarly to `PATH`. Is it a reason we don't want to do that?

Parent-ish issue: #11499

**Example**

    $ nix-shell -p rofi
    $ man rofi
    No manual entry for rofi
    $ exit
    $ nix-env -iA nixos.rofi
    $ man rofi
    <man page shown>

## Technical details

* System: NixOS: 16.09.1389.d7a3160 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1465.fd1dbe5"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21946
