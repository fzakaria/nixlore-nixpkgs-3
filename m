From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pidgin needs GST_PLUGIN_SYSTEM_PATH for audio notifications
Date: Sun, 06 Mar 2016 20:05:33 +0000
Message-ID: <13719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13719
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
```
$ uname -a
Linux $hostname 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux
$ nixos-version
16.03pre77568.40c586b (Emu)
$ nix-env --version
nix-env (Nix) 1.11.2
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre78286.0bf8a1a"
```
## Describe your issue here

pidgin can't play sound by itself. It can run aplay or similar to play its sound files, but out of the box it silently fails to play notification sounds.

afaict pidgin requires and installs gstreamer but isn't set up to find what it needs at runtime. if i manually set GST_PLUGIN_SYSTEM_PATH to a value cribbed from some other package's wrapper script (like firefox), it successfully emits sound.
### Expected result

Notification sounds play out of the box
### Actual result

Notification sounds do not play
### Steps to reproduce
- `nix-env -iA nixos.pidgin` in a fairly empty user environment (no desktop environment or anything fancy)
- go to Tools > Preferences > Sounds
- press the "Preview" button at the bottom

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13719
