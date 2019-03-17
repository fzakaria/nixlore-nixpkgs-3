From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Refresh the font cache after a `nixos-rebuild switch`
Date: Sun, 17 Mar 2019 06:03:28 +0000
Message-ID: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After running `nixos-rebuild switch` occasionally some programs like gpg's pinentry result in square boxes for all of its text. One way to fix this is to run `fc-cache -rf` to refresh the font cache.

Maybe this should be added to the activation scripts or something that runs after a build finishes.

### Steps to reproduce

Sort of difficult to reproduce, I've just seen it many times, and usually I reboot after switching anyway.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.19, Matrix Central, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57780
