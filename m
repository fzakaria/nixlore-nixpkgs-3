From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh HISTFILE is exported when it should not be
Date: Sun, 28 Apr 2019 05:38:08 +0000
Message-ID: <60355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60355
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The nixpkgs zsh module https://github.com/NixOS/nixpkgs/blob/6a73992cfac4f2ab22d346c00228c3c224422865/nixos/modules/programs/zsh/zsh.nix#L192-L195 wants `HISTFILE` to not be exported, but `HISTFILE` is already exported at that point.

### Steps to reproduce

Start a bash shell and observe zsh history get clobbered.

or

Run `typeset -p HISTFILE` and observe an `export HISTFILE=...`

or

Add `typeset -p HISTFILE || true` early to https://github.com/NixOS/nixpkgs/blob/6a73992cfac4f2ab22d346c00228c3c224422865/nixos/modules/programs/zsh/zsh.nix#L182-L183 and observe `export HISTFILE=/dev/null`.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37-hardened, NixOS, 19.09.git.2f96f26 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60355
