From: "seschwar" <seschwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autorandr: upsteam broken and unmaintained
Date: Sat, 14 May 2016 21:38:15 +0000
Message-ID: <15466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15466
X-GitHub-Login: seschwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The autorandr package is affected by wertarbyte/autorandr#38 making the program unable to apply its saved profiles and therefore basically useless.

There is a well maintained [fork](https://github.com/phillipberndt/autorandr)/CLI compatible rewrite in Python which fixes this. However it no longer supports `disper`; only `xrandr`.

I'd like to switch the autorandr package to the fork. What should be about the `disper` support? Just drop it or crate a separate package for `autodisper` from the old autorandr?
### Steps to reproduce

```
$ nix-env -i autorandr
$ autorandr --save default
$ autorandr --change --force
/nix/store/k916lwh2rr91zznmzvpyl6zl5cmfzqa4-xrandr-1.4.3/bin/xrandr: failed to parse 'x' as a position
Try '/nix/store/k916lwh2rr91zznmzvpyl6zl5cmfzqa4-xrandr-1.4.3/bin/xrandr --help' for more information.
```
## Technical details
- System: 16.03.769.f98d57b (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.769.f98d57b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15466
