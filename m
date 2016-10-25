From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X server randomly terminates
Date: Tue, 25 Oct 2016 01:20:04 +0000
Message-ID: <19840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19840
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My X server is randomly terminating "successfully" after 5-10 minutes of begin logged in. [Here's a gist of the log](https://gist.github.com/siddharthist/4c0df84d047dad8178954e62e339e580)

I'm using SLiM and i3-gaps, but can reproduce with gdm, lightdm, kdm, and i3.
### Steps to reproduce

Here's my xserver configuration:
```
  services.xserver = {
    enable = true;
    layout = "us";

    synaptics = {
      enable = true;
      # OSX-like "Natural" two-finger scrolling
      twoFingerScroll = true;
      horizTwoFingerScroll = true;
      horizEdgeScroll = false;
      additionalOptions = ''
        Option "VertScrollDelta"  "-75"
        Option "HorizScrollDelta" "-75"
      '';
    };

    #multitouch.enable = true;
    displayManager.slim.enable = true;
    #displayManager.slim.defaultUser = "siddharthist";
    windowManager.i3-gaps.enable = true;
    windowManager.i3-gaps.configFile = "/home/siddharthist/.config/i3/config";
    monitorSection = ''
      DisplaySize   294 166
    '';
  };
```
## Technical details
- System: 17.03.git.e376ed8 (Gorilla)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19840
