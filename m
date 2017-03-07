From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression: macbook pro 8,2 backlight no longer works right on 17.03
Date: Tue, 07 Mar 2017 13:22:17 +0000
Message-ID: <23594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23594
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In 16.09, `xbacklight` would correctly modify the screen brightness. In 17.03, it does not report failure and changes are reflected in the output of `xbacklight get`, but the screen brightness is not affected.

### Steps to reproduce

`xbacklight +20`
`xbacklight -20`

## Technical details

* System: 17.03beta251.c0ecd31 (Gorilla)
* Nix version: 1.11.7
* Kernel version: 4.9.13
* Xorg version: 1.19.2
* Hardware version: macbookpro8,2 (Early 2011)

The sysfs control in `/sys/class/backlight/gmux_backlight` still works; there is also one at `/sys/class/backlight/intel_backlight`, which seems to be what xbacklight is now controlling and has no effect on the screen brightness.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23594
