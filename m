From: "RacciDev-Bot" <RacciDev-Bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lycheeslicer: install icon from AppImage
Date: Tue, 15 Dec 2026 09:11:32 +0000
Message-ID: <602702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602702
X-GitHub-Login: RacciDev-Bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary of changes

The Lychee Slicer AppImage already contains a 512x512 PNG icon at `usr/share/icons/hicolor/512x512/apps/lycheeslicer.png`, but the package only installed a generated desktop entry without an `Icon=` key, leaving launchers with a generic icon.

- Extract the AppImage with `appimageTools.extract` so the bundled icon is available during install.
- Add `icon = "lycheeslicer"` to the desktop item.
- Install the bundled icon to `$out/share/icons/hicolor/512x512/apps/lycheeslicer.png`.

## Things done

- Built and tested on x86_64-linux on NixOS with `NIXPKGS_ALLOW_UNFREE=1`.
- Verified the built output contains `share/icons/hicolor/512x512/apps/lycheeslicer.png` and the desktop entry has `Icon=lycheeslicer`.
- Ran `nixfmt --check` on `package.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602702
base-commit: 50b05776ca9d0f78c2a3410b434da8d4b54a6561
