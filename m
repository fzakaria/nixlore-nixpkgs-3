From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtcreator: symbol lookup error: /nix/store/[...]-qtbase-5.5.1/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface19registerTouchDeviceEP12QTouchDevice
Date: Thu, 17 Nov 2016 18:55:57 +0000
Message-ID: <20502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20502
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

qtcreator fails to start due to a linking error

### Steps to reproduce

    $ nix-channel --update
    downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.03pre95306.a24728f/nixexprs.tar.xz’...
    downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.03pre95306.a24728f/nixexprs.tar.xz’... [0/0 KiB, 0.0 KiB/ [7727/7835 KiB, 183.6 KiB/s]
    unpacking channels...

    $ nix-env -iA nixos.qtcreator && qtcreator
    warning: name collision in input Nix expressions, skipping ‘~/.nix-defexpr/channels_root/nixos’
    replacing old ‘qtcreator-4.1.0’
    installing ‘qtcreator-4.1.0’
    ~/.nix-profile/bin/qtcreator: symbol lookup error: /nix/store/3jblx6kq8j113sn9r7lql6k5gabk0dy9-qtbase-5.5.1/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface19registerTouchDeviceEP12QTouchDevice

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
 -- `16.03.1299.a8e0739 (Emu)`
* Nix version: (run `nix-env --version`)
 -- `nix-env (Nix) 1.11.2`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
-- `"16.09.773.b8ede35"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20502
