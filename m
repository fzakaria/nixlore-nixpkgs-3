From: "alexherbo2" <alexherbo2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opera constantly crashes
Date: Thu, 03 Oct 2019 13:50:06 +0000
Message-ID: <70322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70322
X-GitHub-Login: alexherbo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Opera (62.0.3331.43) constantly crashes.

### Steps to reproduce

Open the _Extensions_ page by navigating to `chrome://extensions`, enable _Developer mode_ then _Load unpacked_ to select an extension directory.

## Technical details

```
$ opera --version
> 62.0.3331.43
```

```
$ opera
…
(opera:7067): GLib-GIO-ERROR **: 15:53:56.593: No GSettings schemas are installed on the system
…
```

```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.09pre192418.e19054ab3cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70322
