From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to update xfce due to gst-plugins-good not building
Date: Sun, 04 Sep 2016 21:29:21 +0000
Message-ID: <18304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18304
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When doing `nixos-rebuild switch --upgrade`:

```
substitute(): file '/nix/store/96ixnlzkjdn6ncgjkh8d9mkv0ijs57jx-gst-plugins-good-0.10.31/lib/gstreamer-0.10/libgstaasink.la' does not exist
builder for ‘/nix/store/63mvcwjphm4h3jbbzsafprwplza9ggq0-gst-plugins-good-0.10.31.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/gsi6ngr0c6fjqc81a51rsa75yp3gnr4v-xfce4-mixer-4.10.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0kyg5n4rsdkmd5brd2lq7nsl661j0v6d-xfce4-panel-4.12.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/pyic7sg0q81gww167v4q4r6rd6x971xa-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nmy0i9jbyhl5j8m4fwv2wfdifr45hanz-xfce4-session-4.12.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kbj5wwq2aq1zs689s1isidpddzlks98v-nixos-system-xps-16.09pre90254.6b20d5b.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/kbj5wwq2aq1zs689s1isidpddzlks98v-nixos-system-xps-16.09pre90254.6b20d5b.drv’ failed
```
### Steps to reproduce

Relevant config:

```
services.xserver.desktopManager.xfce.enable = true;
```
## Technical details
- System: NixOS: `16.09pre87524.2ef1c6b (Flounder)`
- Nix version: nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18304
