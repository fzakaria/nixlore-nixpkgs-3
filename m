From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bootstrap-tools fails to build
Date: Tue, 31 Jul 2018 14:49:35 +0000
Message-ID: <44265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44265
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It looks like something I probably screwed up on my laptop, since it fails to build on any commit I seem to use now, (a1299c9951b or 03e47c388ac). Can't rollback to see if it was a configuration issue since I deleted it when I ran `nix-clean` (alias to clear all the old stuff). Manually adding `unxz` and `tar` to the script does nothing, even though the executable exists after the edit.

```
building '/nix/store/k68b56gnkskwqf6qk9d3d6zr6qjgmwkp-bootstrap-tools.drv'...
Unpacking the bootstrap tools...
: not foundiawi9wwlpxdkj1l7jkq84dsi3npaz8qk-unpack-bootstrap-tools.sh: line 5:
```


### Steps to reproduce
```
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
git checkout 94cbb8e3cd6
nix-build -A binutils
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-rc7, NixOS, 18.09.git.cb9dd40 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44265
