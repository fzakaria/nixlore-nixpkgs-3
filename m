From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Standardizing and documenting config options
Date: Mon, 23 Apr 2018 23:08:57 +0000
Message-ID: <39394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39394
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually allow packages to specify their own custom options. I'm thinking it could be useful to standardize a few commonly used ones. Maybe we can even do it in a self-documenting way like NixOS modules? I'm thinking of something similar to how Emacs ```defcustom``` works. Here's my list of current configs:

### Current configs
- [ ] ```config.allowUnfree``` - many packages don't respect it (search enableProprietaryCodecs/etc.)
- [ ] ```config.allowBroken```
- [ ] ```config.allowUnsupportedSystem```
- [ ] ```config.allowInsecure```, ```config.permittedInsecurePackages```
- [ ] ```config.whitelistedLicenses```, ```config.blacklistedLicenses
- [ ] ```config.checkMeta```
- [ ] ```config.stdenv.userHook```
- [ ] ```config.replaceStdenv```

### Possible future configs
These are mostly based on common configure options that are used in more than one place.

- [ ] ```config.locale``` - a string describing your locale (default to $LANG)
- [ ] ```config.enableAlsa``` - enable Alsa sound system (true on Linux)
- [ ] ```config.enableWayland``` - enable Wayland (true on Linux)
- [ ] ```config.enableX``` - enable X11 (true on Linux)
- [ ] ```config.enableCocoa``` - whether to enable Apple's proprietary UI framework (true on Darwin)
- [ ] ```config.enableGTK``` - build with GTK support (true)
- [ ] ```config.enableQt``` - build with Qt support (true)
- [ ] ```config.headless``` - bool defining whether GUI stuff should be built (false) Implies wayland=false and x11=false
- [ ] ```config.enableCups`` - CUPS service (true)
- [ ] ```config.enableSystemd`` - whether to compile with SystemD (true)
- [ ] ```config.enableDbus``` - whether to compile with DBUS (true)

How can we standardize this and make sure people are aware of it? A manual section would be nice. Defining something like this as a first step.

```nix
{ config, stdenv }:

{
  allowBroken = mkOption {
    description = "Permanently allow broken packages to be built";
    type = types.bool;
    default = false;
  };

  enableX11 = mkOption {
    description = "Build packages with the X11 support";
    type = types.bool;
    default = stdenv.isLinux;
  };

  enableALSA = mkOption {
    description = "Build packages with ALSA";
    type = types.bool;
    default = stdenv.isLinux;
  };

  enablePulse = mkOption {
    description = "Build packages with PulseAudio";
    type = types.bool;
    default = stdenv.isLinux;
  };

  enableOpenAL = mkOption {
    description = "OpenAL";
    type = types.bool;
    default = stdenv.isLinux;
  };

  enablePort = mkOption {
    description = "PortAudio support";
    type = types.bool;
    default = stdenv.isLinux;
  };

  enableCUPS = mkOption {
    description = "CUPS support";
    type = types.bool;
    default = stdenv.isLinux;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39394
