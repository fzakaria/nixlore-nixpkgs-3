From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mopidy is unable to connect to pulseaudio
Date: Sat, 28 Apr 2018 01:14:05 +0000
Message-ID: <39635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39635
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Mopidy, either in its default configuration for `[audio]` or with the nixos equivalent of the described documentation at https://docs.mopidy.com/en/latest/service/#configure-pulseaudio is unable to properly use pulseaudio, so it can't play any music

### Steps to reproduce

Configure pulseaudio as following

```
  hardware.pulseaudio = {
    enable = true;
    support32Bit = true;
    tcp.enable = true;
  };
```
The main important bit is `tcp.enable = true`

Then in config for mopidy we have

```
  services.mopidy = {
    enable = true;
    extensionPackages = [ pkgs.mopidy-spotify];
    configuration = ''
      [spotify]
      enabled = true
      username = REMOVED
      password = REMOVED

      client_id = REMOVED
      client_secret = REMOVED

      bitrate = 320

      [audio]
      output = pulsesink server=127.0.0.1
    '';
  };
```

The important bit being

```
      [audio]
      output = pulsesink server=127.0.0.1
```

Then when trying to play a song, nothing plays. Using `systemctl status mopidy` I get

```
Apr 28 02:53:02 nixos mopidy[14775]: WARNING  Track is not playable: spotify:track:6gnddzclPNSfTVc1zRW5ML
Apr 28 02:53:02 nixos mopidy[14775]: ERROR    GStreamer error: gst-resource-error-quark: Failed to connect: Connection refused (1)
Apr 28 02:53:02 nixos mopidy[14775]: WARNING  Setting GStreamer state to GST_STATE_PLAYING failed
Apr 28 02:53:02 nixos mopidy[14775]: WARNING  Track is not playable: spotify:track:0aqRkWPAL9BGCvvdSiXaE9
Apr 28 02:53:02 nixos mopidy[14775]: ERROR    GStreamer error: gst-resource-error-quark: Failed to connect: Connection refused (1)
Apr 28 02:53:02 nixos mopidy[14775]: WARNING  Setting GStreamer state to GST_STATE_PLAYING failed
Apr 28 02:53:02 nixos mopidy[14775]: WARNING  Track is not playable: spotify:track:6THch1lM2n5vcv4aG4efjH
Apr 28 02:53:02 nixos mopidy[14775]: ERROR    GStreamer error: gst-resource-error-quark: Failed to connect: Connection refused (1)
Apr 28 02:53:02 nixos mopidy[14775]: WARNING  Setting GStreamer state to GST_STATE_PLAYING failed
Apr 28 02:53:02 nixos mopidy[14775]: WARNING  Track is not playable: spotify:track:2sXZV2KTxprwStuhQ7zJ2f
```
Note that doing

```
hardware.pulseaudio = {
  enable = true;
  package = pulseaudioFull;
  configFile = pkgs.writeText "default.pa" ''
    load-module module-native-protocol-tcp auth-ip-acl=127.0.0.1
  '';
};
```

Doesn't seem to work either (as suggested at https://www.reddit.com/r/NixOS/comments/84h7ks/pulseaudio_with_mopidy/ Using the `tcp.enable` config should amount to the same thing however).

Note that if you remove the `[audio]` config entirely and just let mopidy use the default audio settings, you get this instead

```
Apr 28 03:11:35 nixos pulseaudio[17077]: [pulseaudio] server-lookup.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Apr 28 03:11:35 nixos pulseaudio[17077]: [pulseaudio] main.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3243.bca2ee28db4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3243.bca2ee28db4"`
 - channels(mdedetrich): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39635
