From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: cannot download jdk-8u201-linux-x64.tar.gz from any mirror
Date: Sun, 12 May 2019 21:17:54 +0000
Message-ID: <61397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61397
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In nixos channel 19.03 `sudo -i nixos-rebuild switch --upgrade` fails with following message:
```
  0     0    0     0    0     0      0      0 --:--:--  0:00:07 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download jdk-8u201-linux-x64.tar.gz from any mirror
```
### Steps to reproduce
1. Configure following in nixos configuration:
    ```
    nixpkgs.config = {
      allowUnfree = true;
      allowUnfreeRedistributable = true;
      oraclejdk.accept_license = true;
      oraclejdk.pluginSupport = true;
    };
    environment.systemPackages = with pkgs; [
      oraclejdk
    ];
    ```

1. Run `$ sudo -i nixos-rebuild switch --upgrade`

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.03.172538.7bb74e65365 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172576.c2570ef9071"`
 - channels(ktor): `"nixos-19.03.172286.8ea36d73256"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61397
