From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cursor sporadically starts drifting on Lenovo T460 (Nub / Trackpoint issue)
Date: Tue, 22 Jan 2019 05:44:41 +0000
Message-ID: <54453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54453
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Every so often, seemingly without a trigger, the cursor starts drifting in some direction and I just have to let the nub go for a few seconds until it stops. I exclusively use the nub and have in fact disabled the trackpad. This does not happen while using an external mouse.

My friend is running a similar setup also on a T460 and has the same problem.
I've been running NixOS on this computer for several years now and this has been a consistent problem through all the versions. I'm not sure why I haven't posted an issue before now.

This is similar to, but doesn't seem to be the same as the normal recalibration drifting that nubs do, like when I put light constant pressure on the nub and then it stops until I let go and it drifts backwards. This a) takes much longer to stop drifting and b) drifts with a lot more force. I can actively push as hard as I can and the nub will still slide slowly in the opposite direction.

Might be related to #19022, but is presenting with some different symptoms.

## relevant `configuration.nix` contents
```
  hardware = {
    # middle click scroll
    trackpoint = {
      enable = true;
      emulateWheel = true;
    };
  };
  services.xserver = {
  # disable trackpad
    synaptics.enable = false;
    libinput = {
      # enable trackpoint
      enable = true;
      # middle click scroll
      # scrollMethod = "button";
      # scrollButton = 3;
    };
    inputClassSections = [
    ''
      Identifier "evdev touchpad off"
      MatchIsTouchpad "on"
      MatchDevicePath "/dev/input/event*"
      Driver "evdev"
      Option "Ignore" "true"
    ''
    ];
  };
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.15, NixOS, 19.03pre166449.be445a9074f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166449.be445a9074f"`
 - channels(qolen): `"nixos-18.09pre145679.dae9cf6106d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54453
