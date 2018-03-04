From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird draw artifacts with Nouveau and Plasma
Date: Sun, 04 Mar 2018 22:26:21 +0000
Message-ID: <36314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36314
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running Plasma with the Nouveau drivers, I see various strange artifacts when I mouse over things, type in the terminal or Firefox and in other situations. They look like discolored rectangles. They persist for a while, sometimes going away on their own and sometimes until I do something else like mouse over the control again. I assume they're showing up and disappearing when that area of the screen is redrawn. My monitor is 4k resolution which may or may not be relevant. [Here](https://bugzilla.redhat.com/show_bug.cgi?id=1472408) is a bug report of the same problem on Fedora. There are some screenshots in there, but on my system taking a screenshot actually clears it, both in the screenshot and on the screen itself. I recorded a [short video](https://www.youtube.com/watch?v=k5zwQi4GMdQ). That's me holding shift and left arrow.

### Steps to reproduce

Install NixOS 17.09 from a USB stick onto a machine with an Nvidia GeForce GTX 760. Set `services.xserver.desktopManager.plasma5.enable = true` in `configuration.nix`. Reboot and log in. Mouse over things, type, select stuff, etc until this happens.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.85, NixOS, 17.09.3126.700a717ce9d (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Here's my `configuartion.nix`: https://gist.github.com/enolan/2e4a40d447ce3c2e7dc2b0aa76db37ac

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36314
