From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `disabledModules = [ "services/mail/rspamd.nix" ]` evaluation error
Date: Wed, 21 Feb 2018 19:05:11 +0000
Message-ID: <35286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35286
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description & Steps to reproduce

I think there is an issue with `disabledModules` (and/or the rspamd module?): adding `disabledModules = [ "services/mail/rspamd.nix" ];` triggers the following error:

```
error: The option `services.rspamd.workers' defined in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/mail/rspamd.nix' does not exist.
```

(while the said nix file should never have been imported, as it was supposed to be disabled, as far as I can tell)

I discovered this issue because I have replaced rspamd (waiting for a PR (already merged as of https://github.com/NixOS/nixpkgs/commit/70a085b62f5d02cd73235430270759dbce39b7c8) to reach the next release), and `disabledModules` seemed not to actually disable the whole module, but only parts of it (this is only for background: I think fixing the above reproducer will fix the whole issue.

## Technical details

I currently run:
```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.11.16, channels(root): "nixos-18.03pre127921.9b25b9347d9", channels(ekleog): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

A friend of mine (with a totally unrelated configuration.nix, as far as I can tell), reproduced on `nixos-18.03pre127921.9b25b9347d9`.

The issue did not appear on another machine of mine, running a similar configuration, but that is on the latest release instead of unstable.

cc @LnL7 @vcunat for https://github.com/NixOS/nixpkgs/commit/d88721e4408988202a0ae3cea3f5551ebfa13168
cc @griff for https://github.com/NixOS/nixpkgs/commit/908fc5e14b59650d7b1ea5a0f9e85351f79b2439 (I guess this commit triggered the issue with disabledModules, as it's quite recent)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35286
