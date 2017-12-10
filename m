From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing bash-completion makes bash startup slow on NixOS
Date: Sun, 10 Dec 2017 08:28:16 +0000
Message-ID: <32533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32533
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Opening up a new issue, as the last one,  #22648,  is closed.

`bash-completion` is designed to lazy load completions via [__completion_loader](https://github.com/scop/bash-completion/blob/master/bash_completion#L2043). NixOS's generated `/etc/bashrc` however eagerly sources everything in `$NIX_PROFILES/bash-completion/completions/*` on startup ([bash.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bash/bash.nix#L19)).

This usually isn't a big problem when `bash-completion` isn't installed into a profile, since the big bulk of completion scripts `bash-completion` ships with will be correctly lazy loaded, leaving only a small amount of scripts being sourced on startup.

This however breaks when installing `bash-completion` as everything will be sourced on startup.

### The fix

I believe the fix is simply not sourcing `$NIX_PROFILES/bash-completion/completions/*` via `/etc/bashrc`, leaving it fully up to `bash-completion` lazely load the scripts (it should look in its own nix store path and in `~/.nix-profile/share` via `$XDG_DATA_DIRS` ([ref](https://github.com/scop/bash-completion/blob/master/bash_completion#L2020)).

Though I might've missed something of course so ccing @peti as he's the author of e627d309fd7adc09173955aae672775d92f6be59 and might know if there's any pitfalls in not sourcing on startup.

### Steps to reproduce

- enable `programs.bash.enableCompletion`
- install `bash-completion`, either via. `systemPackages` or `nix-env -iA nixos.bash-completion`
- start a new interactive bash shell

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 18.03.git.4cbbecc (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(hed): `""`
 - channels(root): `"nixos-17.09.1462.07ca7b64d2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32533
