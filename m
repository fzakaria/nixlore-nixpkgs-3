From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Something happened since 32b7b0009 that made my graphics awefully slow
Date: Tue, 10 May 2016 10:51:46 +0000
Message-ID: <15352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15352
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My channel generation 60 is 32b7b0009f168cb7e020d297c2f336ef352e9ec1.
My latest channel update resulted in channel generation 62, which is 7465bcd67a2177c63adeec66398b1b581260b31e.

Something happened in between that made my `ati_unfree` graphics awefully slow. I tried to switch to the open source driver by converting:

``` nix
services.xserver.videoDrivers = [ "ati_unfree" ];
```

into

``` nix
services.xserver.videoDrivers = [ "amd-non-free" ];
```

but it didn't work (x-server crashed without logging anything useful). I tried

``` nix
services.xserver = {
  videoDrivers = [ "ati" ];
  useGlamor = false;
  deviceSection = ''Option "NoAccel" "true"'';
};
```

(someone in IRC mentioned this) as well, but it didn't help.

This was both tested on kernel 4.1 and 4.5.

---

Either way: The above switch to `amd-non-free` was tested on a seperate branch. I then switched back to my master branch where I didn't alter any graphic-related configuration since channel generation 60 and re-build my system after two channel updates. Something in these updates broke the graphics driver and I have awefully slow graphics now (I can almost see how the bash writes the lines) and an awefully high CPU load (I assume it falls back to CPU rendering).
### Steps to reproduce

I don't really see a way to reproduce this besides me sharing my whole `configuration.nix` and my desktop machine. Though I'm more than happy helping debugging this (FYI: I'm on vacation from 12.05. until 22.05).
## Technical details
- System: 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre82105.7465bcd"

---

Until these things are solved, I have to boot into an older generation or reset my channel when rebuilding, I asume?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15352
