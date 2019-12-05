From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.libinput: Allow configuration by input type
Date: Thu, 05 Dec 2019 00:25:18 +0000
Message-ID: <75007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75007
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
PR https://github.com/NixOS/nixpkgs/pull/73785 broke my setup, since it enabled natural scrolling on my mouse when I only wanted it on touchpad. This was my config before:

```nix
{
  xserver = {
    # Enable libinput.
    libinput = {
      enable = true;
      naturalScrolling = true;
    };
  };
}
```

Since now natural scrolling is applied to all devices, I needed to change my config. To fix it, I had to add the following section in my `/etc/nixos/configuration.nix` file:

```nix
{
  xserver = {
    # Enable libinput.
    libinput = {
      enable = true;
    };

    # Set extra config to libinput devices
    extraConfig = ''
      Section "InputClass"
        Identifier "touchpad"
        Driver "libinput"
        MatchIsTouchpad "on"
        Option "NaturalScrolling" "true"
      EndSection
    '';
  };
}
```
The solution above is not exactly good, it is verbose, I lose the type checking from Nix, and also I am configuring libinput related things on `services.xserver` instead of `services.xserver.input`.

However, the change in the PR actually makes sense, since it makes more sense to apply the configuration to any libinput device instead of only in touchpads. There should be a better solution, though.

My proposal would be to have something like this:

```nix
{
  libinput = {
    enable = true;
    touchpad = {
      # Enable naturalScrolling in touchpads
      naturalScrolling = true;
    };
    touchpad = {
      # Only for mouse, set accel profile to flat
      accelProfile = "flat";
    };
  };
}
```
This way, we have much more flexibility, since we can either set a specific configuration to some specific type of device. For even more flexibility, we could support global options too, something like this:

```nix
{
  libinput = {
    enable = true;
    # Disable naturalScrolling globally
    naturalScrolling = false;
    touchpad = {
      # But enable it in touchpads
      naturalScrolling = true;
    };
    touchpad = {
      # Only for mouse, set accel profile to flat
      accelProfile = "flat";
    };
  };
}
```

This would allow us to maintain backwards compatibility, however I don't know if having a global option is really possible/a good idea.

**To Reproduce**
Steps to reproduce the behavior:
1. Using `xserver.libinput`, I can't set some configuration that is only applied in touchpads and not mouses, for example

**Expected behavior**
It would be interesting to have some way to apply libinput configuration to specific device types.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.1, NixOS, 19.09.1484.84586a4514d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1484.84586a4514d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- services.xserver.libinput
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75007
