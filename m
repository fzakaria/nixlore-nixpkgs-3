From: "carnott-snap" <carnott-snap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell PS1 formatting issue
Date: Wed, 04 Jan 2017 23:20:34 +0000
Message-ID: <21663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21663
X-GitHub-Login: carnott-snap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
when I run nix-shell, I get a malformed PS1 that has printed escape characters.

currently:  \\[**\\][nix-shell:~/git/secproxy]$\\[**\\]
- bold represents green text in shell

### Steps to reproduce
run `nix-shell`
`echo $PS1` yields: `\n\[\033[1;32m\][nix-shell:\w]$\[\033[0m\]`

### Proposed solution

Modify line 297 of nix-shell executable:
currently: `            '[ -n "$PS1" ] && PS1="\n\[\033[1;32m\][nix-shell:\w]$\[\033[0m\] "; ' .`
works for me: `            '[ -n "$PS1" ] && PS1="\033[1;32m[nix-shell:\w]$\033[0m "; ' .`

- I assume this is a very hacky, non-portable fix, but this does fix the issue.

## Technical details

* System: macOS version: 10.12.2 (16C67)
* Nix version: nix-env (Nix) 1.11.5
* Nixpkgs version: 17.03pre98135.3ac20e9
* Shell: GNU bash version: 3.2.57(1)-release (x86_64-apple-darwin16)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21663
