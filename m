From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Sat, 22 Oct 2016 19:58:56 +0000
Message-ID: <19785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19785
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On login, `/nix/store/yw76cfca2rnhjm68zdf74sy9jwfv2rfy-set-environment:39: can't find terminal definition for xterm-termite` is printed and the terminal is not fully functional. Rerunning the failed command, `export TERM=$TERM`, restores the terminal to full functionality despite `TERMINFO_DIRS` not having changed from the value it's set to earlier in that script.

Letting the default shell default to `bash` works around the issue.
### Steps to reproduce
1. Configure a user to use `zsh` as the default shell and install `termite.terminfo` in `environment.systemPackages`.
2. Log into that user over ssh from inside termite.
## Technical details
- System: 16.09
- Nix version: 1.11.4
- Nixpkgs version: 16.09.824.e4fb65a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19785
