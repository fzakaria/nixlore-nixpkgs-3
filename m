From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add mirror for Flash Player plugin files
Date: Wed, 10 Apr 2019 19:29:31 +0000
Message-ID: <59276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59276
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It appears that every time Adobe releases a new version of the Flash Player NPAPI plugin, the old versions are deleted from their server. This causes the NixOS stable channels to suddenly stop building any configuration that includes the `pkgs/applications/networking/browsers/mozilla-plugins/flashplayer` derivations because it can't download the binary files from Adobe. This appears to happen [pretty frequently](https://github.com/NixOS/nixpkgs/issues?utf8=%E2%9C%93&q=Flash+player) and every time it happens it's a really annoying experience where I either need to manually change my version of that package that I'm using or wait for a backport to fix it on the stable channel.

It would be really great if we could have some kind of mirror for these files so these updates by Adobe don't randomly break system builds before the flashplayer derivations are patched. Frankly I don't really know what would be involved in setting something like this up correctly for NixOS, but I thought it might be good to start off a discussion about how this is affecting the user experience on NixOS.

### Steps to reproduce

1. Add to `etc/nixos/configuration.nix`
```
environment.systemPackages = [ ... pkgs.firefox ... ];
nixpkgs.config = { ... firefox.enableAdobeFlash = true; ... };
```

2. Wait for Adobe to update Flash Player plugin

3. `nixos-rebuild build` and get error `error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror`

### Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.32, NixOS, 19.03beta172025.91fa6990b25 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.172138.5c52b25283a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59276
