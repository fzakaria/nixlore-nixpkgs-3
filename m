From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: utsushi fails to scan with ES-60W
Date: Sun, 13 Oct 2019 05:22:47 +0000
Message-ID: <71070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71070
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

as discussed https://github.com/NixOS/nixpkgs/pull/70160

utsushi/xsane fails to scan

paper is fed into machine, fails to create PDF with cryptic error message "operation was cancelled" (see screenshot in linked thread)

**To Reproduce**

add to `systemPackages` both `utsushi` and `xsane` (i also have `usbutils`, `sane-backends` and `sane-frontends`, `swingsane`, `skanlite`, `gnome3.simple-scan` for various debugging i've been doing)

add to config
```nix
  hardware.sane.enable = true;
  hardware.sane.extraBackends = with pkgs; [
   pkgs.utsushi
  ];
  services.udev.packages = [
   pkgs.utsushi
  ];
```

point at a recent commit in master

```shell
sudo nix-channel --add https://github.com/NixOS/nixpkgs/archive/5078eba3aa90f2ea87dc84ccc96991bc3f386d97.tar.gz nixos
sudo nixos-rebuild switch --upgrade
```

**Expected behavior**
A clear and concise description of what you expected to happen.

xsane should be able to create PDFs when scanning

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
[thedavidmeister@nixos:~]$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.6, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos"`
 - channels(thedavidmeister): `"nixos-19.09pre185176.1036dc66416"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: utsushi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71070
