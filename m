From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/tools/backup/backup is marked as broken, the reason is wrong
Date: Wed, 09 May 2018 02:45:42 +0000
Message-ID: <40200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40200
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[ backup v4 is marked as broken  ]( https://github.com/NixOS/nixpkgs/blob/e8194c2c5b1710b3504dc7a954cc4d17cbd78ffd/pkgs/tools/backup/backup/default.nix#L12) because it needs ruby 2.1, which is not true which you can see [ at the main page of the project ](http://backup.github.io/backup/v4/installation/). It supports 2.0.* 2.1.* 2.2.* and 2.3.*

### Steps to reproduce

```
nix-channel add ..../18.03-small nixos
nixos-rebuild switch --upgrade 
```
shows 

```
error: Package ‘backup_v4’ in /nix/store/a8s416jxdxkxr75wghqvl3574hkkippw-nixos-18.03.132295.8bf6df2b8e8/nixos/pkgs/tools/backup/backup/default.nix:13 is marked as broken, refusing to evaluate.
```
## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3243.bca2ee28db4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03.132295.8bf6df2b8e8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40200
