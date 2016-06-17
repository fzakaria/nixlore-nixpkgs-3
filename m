From: "halfflat" <halfflat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SIGTRAP in zathura-0.3.3 in print dialog.
Date: Fri, 17 Jun 2016 09:58:51 +0000
Message-ID: <16287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16287
X-GitHub-Login: halfflat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When issuing the ':print' command from within zathura, performing actions within the print dialog will cause zathura to crash with a trace trap.

Printin
### Steps to reproduce
1. Open a pdf document with zathura.
2. Bring up the print dialog, by typing `:print` followed by the return key,
3. Select 'Print to File' (e.g. by pressing the tab key).
4. Click on the text entry box with label 'File:'.

zathura then exits with a trace trap.
## Technical details
- System: 16.03.931.2f1174b (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.931.2f1174b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16287
