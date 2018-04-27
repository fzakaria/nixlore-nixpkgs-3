From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PyCharm Professional doesn't build
Date: Fri, 27 Apr 2018 15:34:26 +0000
Message-ID: <39606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39606
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Tried to make a system upgrade, got this:
```chmod: changing permissions of 'pycharm-2017.3.3': Operation not permitted
chmod: changing permissions of 'pycharm-2017.3.3/bin': Operation not permitted
< many many lines here >
chmod: changing permissions of 'pycharm-2017.3.3/jre64/lib/images/cursors': Operation not permitted
chmod: changing permissions of 'pycharm-2017.3.3/jre64/lib/management': Operation not permitted
chmod: changing permissions of 'pycharm-2017.3.3/jre64/lib/security': Operation not permitted
chmod: changing permissions of 'pycharm-2017.3.3/jre64/lib/security/policy': Operation not permitted
chmod: changing permissions of 'pycharm-2017.3.3/jre64/lib/security/policy/limited': Operation not permitted
chmod: changing permissions of 'pycharm-2017.3.3/jre64/lib/security/policy/unlimited': Operation not permitted
chmod: changing permissions of 'pycharm-2017.3.3/jre64/bin': Operation not permitted
```
Obviously, upgrade can't be completed.

### Steps to reproduce

- have `jetbrains.pycharm-professional` in `environment.systemPackages`.
- run `nixos-rebuild --upgrade switch`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.83, NixOS, 17.09.3047.8bce347f02f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3243.bca2ee28db4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39606
