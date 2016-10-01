From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emby has runtime dependancy on FFmpeg
Date: Sat, 01 Oct 2016 09:26:18 +0000
Message-ID: <19118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19118
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Emby uses ffmpeg for transcoding media and for generating thumbnails. Emby fails to find the FFmpeg binary during the setup wizard but `/run/current-system/sw/bin/ffmpeg` can be specified manually if FFmpeg has been installed separately.
### Steps to reproduce

Add `emby.enable = true` to `/etc/nixos/configuration.nix`, browse to `localhost:8096`, and advance through the wizard.
## Technical details
- System: 17.03pre92039.adfcc2d (Gorilla)
- Nix version:nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre92039.adfcc2d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19118
