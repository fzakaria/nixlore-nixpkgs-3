From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.lockKernelModules hides(?) /boot device
Date: Tue, 05 Sep 2017 12:32:03 +0000
Message-ID: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
So I enabled `security.lockKernelModules`...
The system boots fine but `nixos-rebuild` becomes entirely unusable because the device supposed to be mounted to `/boot` is somehow gone (I get `No such device` with an error code 19).

I assume that adding some module can fix this but I have two issues:

- What is that module?
- Why is it not added by default?

Here is my journal for when it fails:
```
Sep 05 07:50:07 nixus nix-daemon[2084]: accepted connection from pid 3064, user root (trusted)
Sep 05 07:50:07 nixus nix-daemon[2084]: accepted connection from pid 3079, user root (trusted)
Sep 05 07:50:10 nixus nix-daemon[2084]: accepted connection from pid 3085, user root (trusted)
Sep 05 07:50:12 nixus nix-daemon[2084]: accepted connection from pid 3965, user root (trusted)
Sep 05 07:50:12 nixus systemd[1]: boot.automount: Got automount request for /boot, triggered by 3972 (pbxy00fxvjniqw4)
Sep 05 07:50:12 nixus systemd[1]: Mounting EFI System Partition Automount...
Sep 05 07:50:12 nixus systemd[1]: boot.mount: Mount process exited, code=exited status=32
Sep 05 07:50:12 nixus systemd[1]: Failed to mount EFI System Partition Automount.
Sep 05 07:50:12 nixus systemd[1]: boot.mount: Unit entered failed state.
Sep 05 07:50:12 nixus systemd[1]: boot.automount: Got automount request for /boot, triggered by 3972 (pbxy00fxvjniqw4)
Sep 05 07:50:12 nixus systemd[1]: Mounting EFI System Partition Automount...
Sep 05 07:50:12 nixus systemd[1]: boot.mount: Mount process exited, code=exited status=32
Sep 05 07:50:12 nixus systemd[1]: Failed to mount EFI System Partition Automount.
Sep 05 07:50:12 nixus systemd[1]: boot.mount: Unit entered failed state.
Sep 05 07:50:28 nixus systemd[1]: boot.automount: Got automount request for /boot, triggered by 4029 (exa)
Sep 05 07:50:28 nixus systemd[1]: Mounting EFI System Partition Automount...
Sep 05 07:50:28 nixus systemd[1]: boot.mount: Mount process exited, code=exited status=32
Sep 05 07:50:28 nixus systemd[1]: Failed to mount EFI System Partition Automount.
Sep 05 07:50:28 nixus systemd[1]: boot.mount: Unit entered failed state.
Sep 05 07:51:04 nixus systemd[1]: boot.automount: Got automount request for /boot, triggered by 4236 (exa)
Sep 05 07:51:04 nixus systemd[1]: Mounting EFI System Partition Automount...
Sep 05 07:51:04 nixus systemd[1]: boot.mount: Mount process exited, code=exited status=32
Sep 05 07:51:04 nixus systemd[1]: Failed to mount EFI System Partition Automount.
Sep 05 07:51:04 nixus systemd[1]: boot.mount: Unit entered failed state.
Sep 05 07:51:08 nixus xsession[1601]: 1504612268700        addons.webextension.2.0@disconnect.me        WARN        Please specify whether you want browser_style or not in your browser_action options.
Sep 05 07:51:11 nixus xsession[1601]: Extension error: [Exception... "Component returned failure code: 0x8000ffff (NS_ERROR_UNEXPECTED) [nsIPrefBranch.getCharPref]"  nsresult: "0x8000ffff (NS_ERROR_UNEXPECTED)"  location: "JS frame :: jar:file:///home/nequi/.mozilla/firefox/zmb0eif1.default/extensions/@testpilot-addon.xpi!/bootstrap.js :: sendInitialPrefs :: line 753"  data: no] undefined 753
Sep 05 07:51:11 nixus xsession[1601]: [[Exception stack
Sep 05 07:51:11 nixus xsession[1601]: sendInitialPrefs@jar:file:///home/nequi/.mozilla/firefox/zmb0eif1.default/extensions/@testpilot-addon.xpi!/bootstrap.js:753:23
```
### Steps to reproduce

- Enable `security.lockKernelModules` in `configuration.nix`
- `nixos-rebuild boot && boot`
- Disable `security.lockKernelModules` in `configuration.nix`
- `nixos-rebuild boot && boot` <-- Won't work

## Technical details

* System: 17.09pre114257.6b95cf646c (Hummingbird)
* Nix version:nix-env (Nix) 1.11.13
* Nixpkgs version: 17.09pre114257.6b95cf646c
* Sandboxing enabled: build-use-sandbox = true

Ping @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29019
