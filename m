From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bomi player broken
Date: Tue, 12 Mar 2019 19:18:56 +0000
Message-ID: <57532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57532
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bomi returns errors and doesn’t load skins.

/cc @abbradar @oxij 

### Steps to reproduce

1. `nix-shell -p bomi --run bomi`

2. See this:
```
file:///nix/store/sx3dvv0acfm3gxb1i6gxwsqwhfr61cmz-bomi-0.9.11/share/bomi/skins/Tethys/bomi.qml:9:1: Type B.AppWithDock unavailable
     B.AppWithDock {
     ^
file:///nix/store/sx3dvv0acfm3gxb1i6gxwsqwhfr61cmz-bomi-0.9.11/share/bomi/imports/bomi/AppWithDock.qml:15:5: Type Player unavailable
         Player {
         ^
file:///nix/store/sx3dvv0acfm3gxb1i6gxwsqwhfr61cmz-bomi-0.9.11/share/bomi/imports/bomi/Player.qml:150:9: Type PlayInfoView unavailable
             PlayInfoView { }
             ^
file:///nix/store/sx3dvv0acfm3gxb1i6gxwsqwhfr61cmz-bomi-0.9.11/share/bomi/imports/bomi/PlayInfoView.qml:22:9: PlayInfoText is not a type
             PlayInfoText { content: engine.media.name }
             ^
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.155, NixOS, 18.09.2127.5225d4bf019 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(m): `""`
 - channels(root): `"nixos-18.09.2127.5225d4bf019"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57532
