From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (2018) Flashplayer cannot be installed, version mismatch
Date: Tue, 13 Feb 2018 03:10:41 +0000
Message-ID: <34917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34917
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Flash player cannot be downloaded via. systemPackages, nix-env, or firefox/chromium settings
in configuration.nix

### Steps to reproduce
attempt to install adobe flashplayer in any way, manually, or via. the nixos environment.

clearly it's attempting to download a copy of flashplayer from a URL that is no longer valid

## download error
`building path(s) ‘/nix/store/fc30whdr2irkzvylv9lfflf3r6z90ahi-flash_player_npapi_linux.x86_64.tar.gz’
error checking the existence of http://tarballs.nixos.org/sha256/0ijmrk6262a1xcf98g94vdlqxnik9f7igjy08j3a2i4b5bikq479:
curl: (56) Recv failure: Connection reset by peer

trying https://fpdownload.adobe.com/get/flashplayer/pdc/28.0.0.137/flash_player_npapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror`

### Attempted resolution

I modified the .nix-expression that defines the flash version to adjust the url (and confirmed it exists at adobe's domain)

however the /nix/store is a read-only "filesystem", attempts to remount result in no change to these permissions.

### Questions

1. What is the nix-y (proper) way to fix the derivation expression in the channel?

2. Do nix expressions expect a base32 hash of the tarball/gzip, or of the contents?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34917
