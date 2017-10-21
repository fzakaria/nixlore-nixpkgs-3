From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fish prints error on startup
Date: Sat, 21 Oct 2017 10:23:57 +0000
Message-ID: <30645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30645
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On startup, fish prints `set: Tried to change the read-only variable “_”` both in my terminal emulator and the ttys ~~, but not in the terminal emulator when the Xsession is started via slim. On lightdm or manual start through startx however the error persists.~~

### Steps to reproduce
Setup fish as default shell via
`programs.fish.enable = true ;` and `users.extraUsers.<username>.shell = pkgs.fish;`

Start a terminal emulator with fish as shell.

## Technical details

* System: (NixOS: `17.09.1756.c99239bca0 (Hummingbird)`)
* Nix version: (run `nix-env (Nix) 1.11.15`)
* Nixpkgs version: (run `"17.09.1756.c99239bca0"`)
* Sandboxing enabled: (run `build-use-sandbox = false`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30645
