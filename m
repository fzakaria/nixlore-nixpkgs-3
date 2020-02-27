From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fuse doesn't work in appimage runned via appimage-run
Date: Thu, 27 Feb 2020 21:24:24 +0000
Message-ID: <81208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81208
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'd like to use pCloud on NixOS. There provide appimage client for Linux. Client need fuse library to mount virtual drive. So I add fuse to overlays of appimage-run:

```
appimage-run = super.appimage-run.override {
        extraPkgs = p:
          with p; [
            at-spi2-core
            gsettings-desktop-schemas
            fuse3
            fuse
          ];
      }; 
```
Unfortunately it's not working. App start but don't mount drive. I think this is bug or limitation of appimage-run.

**To Reproduce**
Steps to reproduce the behavior:
1. Add fuse to overlays of appimage-run.
2. Run app using fuse via appimage-run

**Expected behavior**
Directory should be mounted via FUSE.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.5, NixOS, 20.03beta321.be346a1f4bd (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta321.be346a1f4bd"`
 - channels(piotrek): `"home-manager, nixos-20.03pre212208.8130f3c1c2b, nixpkgs-20.03pre212208.8130f3c1c2b"`
 - nixpkgs: `/home/piotrek/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81208
