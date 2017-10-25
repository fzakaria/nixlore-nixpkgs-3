From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue when setting primary display with xrandrHeads
Date: Wed, 25 Oct 2017 15:25:04 +0000
Message-ID: <30796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30796
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With this configuration

```nix
{
# ...
services.xserver.xrandrHeads = [ "HDMI1" "HDMI2" ];
}
```

or the equivalent:

```nix
{
# ...
services.xserver.xrandrHeads = [ { output = "HDMI1"; primary = true; } "HDMI2" ];
}
```

`xrandr --current` reports:

```
Screen 0: minimum 8 x 8, current 3840 x 1200, maximum 32767 x 32767
DP1 disconnected primary (normal left inverted right x axis y axis)
HDMI1 connected 1920x1200+0+0 (normal left inverted right x axis y axis) 520mm x 320mm
   1920x1200     59.95*+
   ...
HDMI2 connected 1920x1080+1920+0 (normal left inverted right x axis y axis) 510mm x 290mm
   1920x1080     60.00*+  60.00    50.00    50.00    59.94  
   ...
HDMI3 disconnected (normal left inverted right x axis y axis)
VIRTUAL1 disconnected (normal left inverted right x axis y axis)
```

while I would expect it to report:

```
Screen 0: minimum 8 x 8, current 3840 x 1200, maximum 32767 x 32767
DP1 disconnected (normal left inverted right x axis y axis)
HDMI1 connected primary 1920x1200+0+0 (normal left inverted right x axis y axis) 520mm x 320mm
   1920x1200     59.95*+
   ...
HDMI2 connected 1920x1080+1920+0 (normal left inverted right x axis y axis) 510mm x 290mm
   1920x1080     60.00*+  60.00    50.00    50.00    59.94  
   ...
HDMI3 disconnected (normal left inverted right x axis y axis)
VIRTUAL1 disconnected (normal left inverted right x axis y axis)
```

like when I first run:

```
xrandr --output HDMI1 --auto --primary --output HDMI2 --auto --right-of HDMI1
```

Why is `DP1` set as the primary display in the first case?

### Steps to reproduce

I can provide more information on my setup if this bug is not easy to reproduce.

## Technical details

* System: 17.09.1716.68ef4b14bc
* Nix version: nix-env (Nix) 1.11.15
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30796
