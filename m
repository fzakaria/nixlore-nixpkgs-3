From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy-youtube can't find opus codec
Date: Mon, 20 Nov 2017 18:35:04 +0000
Message-ID: <31870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31870
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mopidy-youtube doesn't work. I added it to `mopidy.extensionPackages` in my system configuration. It fails like this:

```
INFO     Searching YouTube for query 'search query'
WARNING  Could not find a Opus decoder to handle media.
WARNING  GStreamer warning: gst-stream-error-quark: No decoder available for type 'audio/x-opus, rate=(int)48000, cha
ERROR    GStreamer error: gst-core-error-quark: Your GStreamer installation is missing a plug-in. (12)
```

[Here is my whole system declaration at this point.](https://github.com/mekeor/config/blob/1f646f351a88c2fa2199405b491999ab6dc02cce/nix/system.nix)

### Steps to reproduce

Add something like this to your system declaration:

```nix
{
  # ...
  services = {
    mopidy = {
      enable = true;
      extensionPackages = [
        pkgs.mopidy-local-sqlite
        pkgs.mopidy-musicbox-webclient
        pkgs.mopidy-youtube
      ];
    };
  };
  # ...
}
```

The mopidy-musicbox-webclient should provide a web interface at `localhost:6680`. In search, you can search a video from YouTube. Click to try to play it.

## Technical details

I'm using the current stable branch.

## Useful links

- [declaration of mopidy-youtube as nixpkg](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/mopidy-youtube/default.nix)
- [declaration of mopidy as nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/mopidy/default.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31870
