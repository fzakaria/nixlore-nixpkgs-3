From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpg fails to use yubikey
Date: Mon, 13 Apr 2020 06:20:39 +0000
Message-ID: <85127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85127
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be a problem (possibly related to 59281f742a0ce8def71be3576129b4178ec579bb) communicating with the yubikey when using libusb-compat.

**To Reproduce**
```
❯ gpg --card-status
gpg: selecting card failed: No such device
gpg: OpenPGP card not available: No such device
```
Then, using a gpg with `libusb = libusb1`
```
❯ pkill gpg-agent
❯ $(nix-build --no-out-link -E 'with import <nixpkgs> {}; gnupg.override { libusb = libusb1; }')/bin/gpg --card-status
[ gpg finds the card and works correctly ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85127
