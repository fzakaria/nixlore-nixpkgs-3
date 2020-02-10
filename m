From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Reaper_=E2=80=93_jack_backend_not_configured?=
Date: Mon, 10 Feb 2020 21:36:02 +0000
Message-ID: <79763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79763
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
NixOS’ Reaper package is not configured to work with Jack2 backend.

**To Reproduce**
```nix
# install jack2 libjack2 and reaper
environment.systemPackages = with pkgs;
    [
      jack2
      libjack2
      reaper
    ];

# enable jack2
services.jack = {
    jackd.enable = true;
    # device depends on your audiocard (cat /proc/asound/cards)
    jackd.extraOptions = [ "-dalsa" "--device" "hw:1" "--period" "128" "--nperiods" "2" "--rate" "48000" ];
    alsa.enable = false;
    loopback = {
      enable = true;
      dmixConfig = ''
        period_size 2048
      '';
    };
  };

# add user to "jackaudio"
users.users.tcip = {
    extraGroups = ["jackaudio" ];
  };
```

**Expected behavior**
Reaper should manage jack backend. See for instance [ardour](https://github.com/NixOS/nixpkgs/blob/c49da6435f314e04fc58ca29807221817ac2ac6b/pkgs/applications/audio/ardour/default.nix).
For now, Reaper only says `JACK [not installed on system]` in Reaper Preferences/Audio/Device.

**Additional context**
Everything is working fine on my system with jack2 (Ardour, Supercollider, VLC, etc.), except Reaper.

**Metadata**
```console
[tcip@tlap:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/5h35s50503spks8gkxdv3kk4szz8vx9g-bash-interactive-4.4-p23-dev
copying path '/nix/store/5h35s50503spks8gkxdv3kk4szz8vx9g-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.17, NixOS, 19.09.2036.c49da6435f3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2036.c49da6435f3, musnix"`
 - channels(tcip): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79763
