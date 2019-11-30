From: "Programmerino" <Programmerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudatoolkit build fails with "cd: pkg/run_files: no such file or directory"
Date: Sat, 30 Nov 2019 03:37:29 +0000
Message-ID: <74720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74720
X-GitHub-Login: Programmerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When building ```cudatoolkit``` on ```unstable```, the build will fail with:
```
/nix/store/whpnlfj79vd8p175rp1bwg0x7wz5lmj1-stdenv-linux/setup: line 1301: cd: pkg/run_files: No such file or directory
builder for '/nix/store/88l0mjgisahp4qrpymwm5nzal07iykdz-cudatoolkit-10.1.243.drv' failed with exit code 1
```
I also got somebody else on the IRC to reproduce this.

### Steps to reproduce
Include ```cudatoolkit``` in ```buildInputs``` or any other action that attempts to install it.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.86, NixOS, 20.03pre203172.0ee0489d42e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(davis): `""`
 - channels(root): `"nixos-20.03pre203172.0ee0489d42e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74720
