From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin DRM module failure
Date: Tue, 13 Nov 2018 15:49:11 +0000
Message-ID: <50315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50315
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to play music from https://music.amazon.de/ through firefox-bin with DRM module enabled in config. No music is playing.
On stderr the following message can be observed around the time that the website os opened:
`(/nix/store/964rifgrzk5p6xbn9z0mg92qfjsimfrq-firefox-release-bin-unwrapped-63.0/usr/lib/firefox-bin-63.0/firefox:4011): dconf-WARNING **: 16:23:05.284: Unable to open /run/opengl-driver/share/dconf/profile/user: Permission denied`

### Steps to reproduce

1. Open ${pkgs.firefox-bin}/bin/firefox in Terminal
2. Enable DRM in the settings
3. Open website https://music.amazon.de/
4. Login with a valid user that has music available
5. Try to play a song and listen to silence.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.17, NixOS, 18.09.1262.f99bab3e612 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1262.f99bab3e612"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50315
