From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BD+ decoding library does not work
Date: Sat, 14 Dec 2019 12:52:13 +0000
Message-ID: <75646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75646
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Commercial movie blu-ray disc doesn't play on VLC. I have previously watched it successfully (maybe not under NixOS though) and I haven't used other commercial blu-ray discs after that.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable bdplus and AACS by adding to `configuration.nix`:
```
    nixpkgs.overlays = [
      (
        self: super: {
          libbluray = super.libbluray.override {
            withAACS = true;
            withBDplus = true;
          };
        }
      )
    ];
    environment.systemPackages = with pkgs; [
      vlc
    ];
```
2. Run `sudo nixos-rebuild boot` and reboot.
3. Put the blu-ray disc to the disc drive and open VLC. The disc is mounted and I can see the disc name on the left panel. Click Discs and double-click on the disc name to play.

An error pop-up appears:
```
Blu-ray error:
Your system BD+ decoding library does not work. Missing configuration?
Your input can't be opened:
VLC is unable to open the MRL 'bluray:///dev/sr0'. Check the log for details.
```

Looking at the console, I can see a bit more details:

```
$ vlc
VLC media player 3.0.8 Vetinari (revision 3.0.8-0-gf350b6b5a7)
[000000000187d5d0] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[00000000018805b0] main playlist: playlist is empty
aacs.c:170: ignoring empty drl
bdplus_config.c:255: VM configuration not found
bdplus.c:240: bdplus_init() failed! (0x1919350)
dec.c:223: bdplus_init() failed
bdj.c:746: BD-J check: Failed to load JVM library
disc.c:424: error opening file CERTIFICATE/id.bdmv
disc.c:424: error opening file CERTIFICATE/BACKUP/id.bdmv
bdj.c:746: BD-J check: Failed to load JVM library
```

**Expected behavior**

I expected the blu-ray movie to play successfully.

**Additional context**

The disc is at least 5 years old (movie from 1988, disc copyright info says 2009), so it's not a very recent disc. Indeed, I have watched it previously with VLC. I think it has been even NixOS when I've been testing this configuration when I first wrote it maybe 1-2 years back, but I'm not sure.

**Metadata**

```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 20.03.git.ef4ce9e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - nixpkgs: `/etc/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75646
