From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zoom black video on NixOS
Date: Tue, 29 May 2018 12:05:11 +0000
Message-ID: <41203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41203
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently Zoom on master launches, but the camera video is black. This happens to be with one of updated SYSTEM packages.

So far, I've figured the following:

1. This is SYSTEM issue. I've found that with following Nixpkgs revisions it works:
```
  nixos-2018-04-04 = mkNixpkgs {
    rev = "ea145b68a01";
  };

  nixos-pre-libvnd-change = mkNixpkgs {
    rev = "01b254ec50299f1fe1d3e9a4eb9a002f6fe0c84d";
    patches = [
      { meta.description = "ostree-patch-new-version";
        url = "https://github.com/NixOS/nixpkgs/commit/546696e367fe94159aa7765313d93caffd11fb37.patch";
        sha256 = "01jmdfzzcsidmah269m51020g2waf7j4dbnwr7chif8cci8096qy";
        name = "ostree-patch.diff";
      }
      { meta.description = "fix-build-webkitgtk";
        url = "https://github.com/NixOS/nixpkgs/pull/38375/commits/50585295724de4d971dec1e4258daf047ce7da54.patch";
        sha256 = "1mjf0ydrfl6js1flv4hgg1i0gcamxwpd0yspgd9ai0aalnjqh6m4";
        name = "webkitgtk.diff";
      }
    ];
  };
```
2. Zoom from master also works on that revision (camera video works)
3. I haven't yet bisected this, but with following revision camera video doesn't work
```
  nixos-2018-05-21 = mkNixpkgs {
    rev = "5da85431fb1";
  };
```
4. It may be of interest - I'm using Gnome Shell as DM.
5. Running nix-diff on my system closures revealed the following changes:
```
    - dbus-1.10.24
    - e2fsprogs-1.44.0
    - fuse-3.2.1
    - linux-4.15.12
    - sudo-1.8.22
    + dbus-1.12.6
    + e2fsprogs-1.44.1
    + fuse-3.2.3
    + linux-4.16.10
    + perl-Net-DBus-1.1.0
    + perl-XML-Parser-2.44
    + perl-XML-Twig-3.52
    + sudo-1.8.23
```
I assume that this happens to be something with DBus or kernel then (Zoom has own DBus in Qt bundle)

### Steps to reproduce
Install Zoom and launch new video conference. Screen is black.


This probably isn't dupe of https://github.com/NixOS/nixpkgs/issues/40776, but perhpas related

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41203
