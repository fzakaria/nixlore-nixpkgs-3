From: "margaretjoanmiller" <margaretjoanmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc linking issues
Date: Sun, 26 Feb 2017 08:38:28 +0000
Message-ID: <23203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23203
X-GitHub-Login: margaretjoanmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
For some reason, status bar applications (bar-xft and dzen2, specifically) output errors like this:
```bash
lemonbar: relocation error: /nix/store/amjgskg17wv125v9kahqdfxh8sx6mxgp-glibc-2.24/lib/libpthread.so.0: symbol __libc_dl_error_tsd, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
```
Installing glibc locally and running bar or dzen2 seems to solve the problem. However, this causes basic utilities like clear to output garbage, seemingly random errors with random unicode symbols. Installing glibc globally fixes the issue. I have to do this every time I reboot my computer.

### Steps to reproduce
1. Install bar-xft and use zsh as the user's shell.
2. Attempt to launch bar-xft (or "lemonbar") and receive the error.
3. `nix-shell -i glibc`
4. Launch bar.
5. Try running 'clear' and see a random spaghetti error.
6. Add "glibc" to /etc/nixos/configuration.
7. `sudo nixos-rebuild --upgrade`
8. Profit? But not really because I have to jump through these hoops every time I start my computer.

## Technical details

* System: 17.03pre101839.53a2baa (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03pre101839.53a2baa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23203
