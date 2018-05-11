From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X fails when using networkmanager or pulseaudio
Date: Fri, 11 May 2018 23:53:35 +0000
Message-ID: <40389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40389
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I had used NixOS for several months without any problems, however recently I've had quite a few nasty problems.

When I use `networking.networkmanager.enable = true;` or `hardware.pulseaudio.enable = true;` it causes X to fail.

To be more specific, when I try to boot it dumps me into a tty login prompt (rather than activating X like it should).

After logging into the tty prompt, all sorts of weird things happen: trying to do almost anything causes it to lock up completely. And when I try to shutdown it displays "Waiting for X to stop..." and "Waiting for Network Manager to stop...", which never goes away.

This didn't used to happen, so it is a regression.

[Here is a gist which gives a minimal configuration which reproduces the problem for me.](https://gist.github.com/Pauan/c8687b5d8d1c289e66f587f0aa88d6b5)

[And here is the output of `journalctl`.](https://gist.github.com/Pauan/4ca28502d65ac16aee994239afc1beaa)

### Steps to reproduce

1. Install NixOS unstable.

2. Add this to your `configuration.nix`:

   ```
   networking.networkmanager.enable = true;
   hardware.pulseaudio.enable = true;
   services.xserver.enable = true;
   services.xserver.displayManager.sddm.enable = true;
   services.xserver.desktopManager.plasma5.enable = true;
   ```

3. Run `nixos-rebuild boot`

4. Try to boot.

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09pre139651.6db7f92cc2a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40389
