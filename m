From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logrotate fails to build on current master
Date: Thu, 03 Aug 2017 20:46:10 +0000
Message-ID: <27916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27916
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :)

## Issue description
logrotate fails to build on current master
See https://hydra.nixos.org/build/57335219

### Steps to reproduce
With current master:
`nix-build '<nixpkgs>' --option build-use-chroot true --option build-use-sandbox true --keep-going -K -A logrotate`

## Technical details
Did a quick bisect leading me to 093cc00cdd9d8cf31ecce5bc1dd3645c460a1b98 or 3739858571e24e5f5a97a0627369826b240fb8e0 (ping @Ericson2314)
Unfortunately my battery is running low so I can not pinpoint which of those 2 introduced the issue at the moment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27916
