From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Losing audio on the host when VirtualBox is installed
Date: Tue, 26 Apr 2016 13:05:40 +0000
Message-ID: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I enable `virtualisation.virtualbox.host.enable = true;` I reliably lose the sound on next reboot. Switching to the previous generation restores the sound again.

```
$ pactl info
Server String: /run/user/1000/pulse/native
Library Protocol Version: 30
Server Protocol Version: 30
Is Local: yes
Client Index: 30
Tile Size: 65472
User Name: zimbatm
Host Name: xps13
Server Name: pulseaudio
Server Version: 8.0-rebootstrapped
Default Sample Specification: s16le 2ch 44100Hz
Default Channel Map: front-left,front-right
Default Sink: auto_null
Default Source: auto_null.monitor
Cookie: 9a4a:e597
```

I think it might be due to the udev triggers that are being installed but I don't really know. Looking for some clues on how to dig this further.
## Technical details
- System: `16.09pre79453.32b7b00 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09pre79453.32b7b00`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15005
