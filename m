From: "Shkiv" <Shkiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot change 'channels(root)' using NixOps
Date: Thu, 31 May 2018 15:42:18 +0000
Message-ID: <41316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41316
X-GitHub-Login: Shkiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cannot change 'channels(root)' using NixOps.

### Steps to reproduce
1. Change `system.stateVersion = "17.09";` to 18.03.
2. Set `channelURL = "https://nixos.org/channels/nixos-18.03"` in `nixpkgs/default.nix`
2. Enter `nixops-shell`
3. Run `nixops deploy`
4. Deploy the configuration
5. Run `nix-shell -p nix-info --run "nix-info -m"`
6. Check `channels(root)`

## Technical details
```
Your nixpkgs is 0 days old before latest channel, (channel is at commit 8aa385069f830fc801c8a04d2bd8a70a02be3de4)
NIX_PATH was pinned to nixpkgs=/nix/store/qjdy255ivq0mabglcqbmyl73azjid5pd-nixpkgs-patched:fleet=/home/mrom/production/fleet (from https://github.com/NixOS/nixpkgs/archive/8aa385069f830fc801c8a04d2bd8a70a02be3de4.tar.gz)
- with patch 'nixos-shell' (https://github.com/NixOS/nixpkgs/compare/master...danbst:nixos-shell.diff)
- with patch 'create journald cursor before system activation' (/nix/store/ifyqivd75a4r0rbfp9rav73knqm02m8x-patch-journal-cursor)
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.46, NixOS, 18.03pre-git (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-17.09.2752.fea24301317"`
 - nixpkgs: `/nix/store/qjdy255ivq0mabglcqbmyl73azjid5pd-nixpkgs-patched`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41316
