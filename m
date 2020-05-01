From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Fri, 01 May 2020 07:28:11 +0000
Message-ID: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With a bluetooth config shown as below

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
    config = {
      General = {
        Enable = "Source,Sink,Media,Socket";
      };
    };
  };
```
When you are playing audio in some program, i.e. `chrome`/`vlc` and then you connect to a bluetooth speaker/earphones, you are forced to run

```
systemctl --user daemon-reload; systemctl --user restart pulseaudio
```
In order to get the audio to play on the speakers. Sometimes you have to even manually restart the program.

**To Reproduce**
Steps to reproduce the behavior:
1. Set up bluetooth config as described above
2. Play  some audio (lets say youtube video via chrome)
3. Connect to some blutooth speakers/earphones/headphones

**Expected behavior**
The audio to automatically play through the bluetooth speakers/earphones/headphones assuming you successfully connect to them.

**Additional context**
I am running NixOS unstable with KDE

**Notify maintainers**
Maintainers for PulseAudio/Bluetooth packages could not be found.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.7, NixOS, 20.09pre223023.fce7562cf46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre223023.fce7562cf46"`
 - channels(mdedetrich): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/home/mdedetrich/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute: [bluez pulseaudio kde]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86441
