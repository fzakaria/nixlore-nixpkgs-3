From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak can't install application: Peer failed to perform TLS handshake
Date: Sat, 19 Jan 2019 14:54:44 +0000
Message-ID: <54322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54322
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't install applicaiton with Flatpak

All try end with `error: Failed to install org.freedesktop.SOMETHING/x86_64/18.08: While pulling runtime/org.freedesktop.SOMETHING/x86_64/18.08 from remote flathub: Peer failed to perform TLS handshake`


### Steps to reproduce

Enable Flatpak service : [`services.flatpak.enable`](https://nixos.org/nixos/options.html#flatpak)

Install [`Flatpak`](https://nixos.org/nixos/packages.html#flatpak)

Add Flathub repository

```sh
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
```

Try to install an application

```sh
flatpak install --assumeyes --user --verbose flathub com.spotify.Client
F: Opening user flatpak installation at path /home/pinage404/.local/share/flatpak
F: No installations directory in /nix/store/i7rvn1sa0l7dnjv18pykg4i2nax8z1d6-flatpak-1.0.5/etc/flatpak/installations.d. Skipping
F: Fetching summary file for remote ‘flathub’
F: Fetching summary file for remote ‘flathub’
F: Transaction: install flathub:app/com.spotify.Client/x86_64/stable[*]
F: Updating remote metadata for flathub
F: marking op install:app/com.spotify.Client/x86_64/stable resolved to 8f0a500bf0edc7a66c390921bb0ea34506fbd1fbf819edd4760b1b29a331af37
Required runtime for com.spotify.Client/x86_64/stable (runtime/org.freedesktop.Platform/x86_64/18.08) found in remote flathub
F: Transaction: install/update flathub:runtime/org.freedesktop.Platform/x86_64/18.08[$old]
F: marking op install/update:runtime/org.freedesktop.Platform/x86_64/18.08 resolved to 5ff8a9d6f9a66a25b95aed8f6b0f476531a291738619cf4cfa0bd74e19697f19
GLib-GIO-Message: 15:49:50.264: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
F: Transaction: install/update flathub:runtime/org.freedesktop.Platform.Locale/x86_64/18.08[/fr]
F: Transaction: install/update flathub:runtime/org.freedesktop.Platform.VAAPI.Intel/x86_64/18.08[$old]
F: Transaction: install/update flathub:runtime/org.freedesktop.Platform.html5-codecs/x86_64/18.08[$old]
F: marking op install/update:runtime/org.freedesktop.Platform.html5-codecs/x86_64/18.08 resolved to 048b7af42a99ae71de0344fae065045104c00219333e8e46a22f488f61f6bd52
F: marking op install/update:runtime/org.freedesktop.Platform.VAAPI.Intel/x86_64/18.08 resolved to 06d7699cc7409ed046f79a0c5535796990f345cd99ca4804b33046fdd7c84f09
F: marking op install/update:runtime/org.freedesktop.Platform.Locale/x86_64/18.08 resolved to 8e297b5ae01eeb036819dc40171e7550e7d7a87af6bf3439efae0e214c8f9ec9
Installing in user:
org.freedesktop.Platform/x86_64/18.08              flathub 5ff8a9d6f9a6
org.freedesktop.Platform.Locale/x86_64/18.08       flathub 8e297b5ae01e
org.freedesktop.Platform.VAAPI.Intel/x86_64/18.08  flathub 06d7699cc740
org.freedesktop.Platform.html5-codecs/x86_64/18.08 flathub 048b7af42a99
com.spotify.Client/x86_64/stable                   flathub 8f0a500bf0ed
  permissions: ipc, network, pulseaudio, x11, dri
  file access: xdg-music:ro, xdg-pictures:ro
  dbus access: org.freedesktop.Notifications, org.gnome.SessionManager, org.gnome.SettingsDaemon
  dbus ownership: org.mpris.MediaPlayer2.spotify
  tags: proprietary
Installing for user: org.freedesktop.Platform/x86_64/18.08 from flathub
[###########         ] Downloading files: 3996/7558 77,7 MB (836,0 kB/s)
error: Failed to install org.freedesktop.Platform/x86_64/18.08: While pulling runtime/org.freedesktop.Platform/x86_64/18.08 from remote flathub: Peer failed to perform TLS handshake
```

```sh
flatpak install --assumeyes --user --verbose flathub com.visualstudio.code
F: Opening user flatpak installation at path /home/pinage404/.local/share/flatpak
F: No installations directory in /nix/store/i7rvn1sa0l7dnjv18pykg4i2nax8z1d6-flatpak-1.0.5/etc/flatpak/installations.d. Skipping
F: Fetching summary file for remote ‘flathub’
F: Fetching summary file for remote ‘flathub’
F: Transaction: install flathub:app/com.visualstudio.code/x86_64/stable[*]
F: Updating remote metadata for flathub
F: marking op install:app/com.visualstudio.code/x86_64/stable resolved to 190dc6a2318ec15ac40f951ade68e784517da4eeb5e218f8652cc71dadd8359e
Required runtime for com.visualstudio.code/x86_64/stable (runtime/org.freedesktop.Sdk/x86_64/18.08) found in remote flathub
F: Transaction: install/update flathub:runtime/org.freedesktop.Sdk/x86_64/18.08[$old]
F: marking op install/update:runtime/org.freedesktop.Sdk/x86_64/18.08 resolved to c3f62b801fec84408ad169b44bcea9b30e2acf7881727045a24b3953ff0de791
GLib-GIO-Message: 15:50:50.248: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
F: Transaction: install/update flathub:runtime/org.freedesktop.Sdk.Locale/x86_64/18.08[/fr]
F: Transaction: install/update flathub:runtime/org.freedesktop.Platform.html5-codecs/x86_64/18.08[$old]
F: Transaction: install/update flathub:runtime/org.freedesktop.Platform.VAAPI.Intel/x86_64/18.08[$old]
F: marking op install/update:runtime/org.freedesktop.Platform.VAAPI.Intel/x86_64/18.08 resolved to 06d7699cc7409ed046f79a0c5535796990f345cd99ca4804b33046fdd7c84f09
F: marking op install/update:runtime/org.freedesktop.Platform.html5-codecs/x86_64/18.08 resolved to 048b7af42a99ae71de0344fae065045104c00219333e8e46a22f488f61f6bd52
F: marking op install/update:runtime/org.freedesktop.Sdk.Locale/x86_64/18.08 resolved to 19f9cf40d3fe49023dac295a36cd327763ac2e91124a9b011fb24d711389da38
Installing in user:
org.freedesktop.Sdk/x86_64/18.08                   flathub c3f62b801fec
org.freedesktop.Sdk.Locale/x86_64/18.08            flathub 19f9cf40d3fe
org.freedesktop.Platform.html5-codecs/x86_64/18.08 flathub 048b7af42a99
org.freedesktop.Platform.VAAPI.Intel/x86_64/18.08  flathub 06d7699cc740
com.visualstudio.code/x86_64/stable                flathub 190dc6a2318e
  permissions: ipc, network, pulseaudio, ssh-auth, x11, dri, devel
  file access: host, xdg-config/kdeglobals:ro
  dbus access: com.canonical.AppMenu.Registrar, com.canonical.AppMenu.Registrar.*, org.freedesktop.Flatpak, org.freedesktop.Notifications, org.freedesktop.secrets
  tags: proprietary
Installing for user: org.freedesktop.Sdk/x86_64/18.08 from flathub
[####################] Downloading files: 478/25158 36,0 MB (818,7 kB/s)
error: Failed to install org.freedesktop.Sdk/x86_64/18.08: While pulling runtime/org.freedesktop.Sdk/x86_64/18.08 from remote flathub: Peer failed to perform TLS handshake
```


## Technical details

```sh
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(pinage404): `"nixos-18.09.1922.97e0d53d669, nixos-unstable-19.03pre166449.be445a9074f, unstable"`
 - channels(root): `"nixos-18.09.1853.c2950341d03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

flatpak --version
Flatpak 1.0.5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54322
