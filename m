From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC cannot print its configuration options
Date: Sun, 02 Oct 2016 05:26:06 +0000
Message-ID: <19151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19151
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems like any version of GCC 5.4.0 compiled by Nix cannot print its own configuration options when you run it with the `-v` option.  Usually GCC prints a line that says "Configured with:" followed by the arguments that were passed to its configure script.
### Steps to reproduce

Run `nix-shell -p hello` and then run `gcc -v`.  It just says "Configured with:" and has no configuration options on that line.
### Workaround

I suppose I can just look at the derivation files for the GCC in question to see how it was configured/built.
## Technical details
- System: Arch Linux x86_64
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre88195.26d2577

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19151
