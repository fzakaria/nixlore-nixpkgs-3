From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth headsets require manual restart of daemon-reload/pulseaudio
Date: Fri, 01 Nov 2019 15:17:45 +0000
Message-ID: <72436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72436
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This bug report is to solve the issue described in the NixOS wiki here https://nixos.wiki/wiki/Bluetooth, specifically

> You will need to restart PulseAudio; try systemctl --user daemon-reload; systemctl --user restart pulseaudio. 

This issue occurs when you try and connect headsets via bluetooth when using pulseaudio. Sometimes you can't hear anything and running

```sh
systemctl --user daemon-reload; systemctl --user restart pulseaudio. 
```

temporarily solves the issue.

**To Reproduce**
Steps to reproduce the behavior:
1. Connect bluetooth earphones
2. Sometimes audio does not play through the earphone

**Expected behavior**
For bluetooth earphones/headphones to consistently work pairing them without manually having to run `systemctl --user daemon-reload; systemctl --user restart pulseaudio` as a workaround.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7, NixOS, 20.03pre198214.4cd2cb43fb3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre198214.4cd2cb43fb3, nixpkgs-unstable-20.03pre197053.d08a7431561"`
 - channels(mdedetrich): `"nixpkgs-19.09pre188239.c0e56afddbc"`
 - nixpkgs: `/home/mdedetrich/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
Relevant nix configuration
```
  hardware.pulseaudio = {
    enable = true;
    support32Bit = true;
    extraModules = [ pkgs.pulseaudio-modules-bt ];
    package = pkgs.pulseaudioFull;
    tcp = {
      enable = true;
      anonymousClients.allowedIpRanges = ["127.0.0.1"];
    };
  };

  hardware.bluetooth = {
    enable = true;
  };

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72436
