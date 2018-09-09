From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RetroShare appimage fails with appimage-run: libtasn1.so.6: cannot open shared object file
Date: Sun, 09 Sep 2018 22:08:35 +0000
Message-ID: <46447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46447
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running the latest RetroShare appimage (which I have to do, as the packaged retroshare in Nixpkgs no longer compiles), it errors with:

```
/home/kevin/.cache/appimage-run/83cfb5eb2a6f9083f1cd2510968e2e592c34de610075993526ea6730914246d9/squashfs-root/usr/bin/retroshare: error while loading shared libraries: libtasn1.so.6: cannot open shared object file: No such file or directory
```

Perhaps it's a case of a missing dependency in the appimage FHS env.

### Steps to reproduce

1. Run `appimage-run ./RetroShare-0.6.4.20180313.0e6d27ad-x86_64.AppImage`.
2. See error :(

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.6, NixOS, 19.03.git.ad13c08 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46447
