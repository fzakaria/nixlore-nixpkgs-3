From: "dimatomp" <dimatomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sakura from unstable channel: SIGSEGV on start
Date: Tue, 28 Jun 2016 23:10:45 +0000
Message-ID: <16584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16584
X-GitHub-Login: dimatomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

sakura terminal from unstable channel fails to launch with an error: 

```
** (sakura:9007): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Segmentation fault
```

I have read #16327, neither `NO_AT_BRIDGE=1` nor `services.gnome3.at-spi2-core.enable = true;` helped; maybe because the problem is not related to accessibility bus.
### Steps to reproduce
1. Install `sakura` from unstable channel, in either way:
   - `nix-env -iA nixos_unstable.sakura`
   - `nixos-rebuild` from unstable channel
2. Launch sakura
## Technical details
- System: `nixos-16.03.948.a96c308 (Emu)`
- Nix version: `1.11.2`
- Nixpkgs version: `16.03.948.a96c308`
- Window manager: `bspwm-0.9.1`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16584
