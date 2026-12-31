From: "sogik" <sogik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blodo: init at 0.3.0
Date: Thu, 31 Dec 2026 16:14:54 +0000
Message-ID: <609886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609886
X-GitHub-Login: sogik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I am the author of Blodo. This adds Blodo, a keyboard-driven file manager written in the Blood language, as an AppImage-based package modelled on pkgs/by-name/ca/caprine-bin (appimageTools.wrapType2).

- Fetches the official v0.3.0 x86_64 AppImage.
- Installs the desktop entry (dropping the X-AppImage line) and the hicolor icon.
- aarch64 is left out for now (the AppImage exists, but like caprine-bin the derivation is x86_64 only).

I verified the same release locally: it installs and opens a window on clean Arch, Debian and Fedora images.

Things I would like a reviewer to check: whether the desktop and icon integration is complete, and any nixpkgs convention I missed (I am not a maintainer).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609886
base-commit: 810229776536b5c4b0d5582da067b8a96178049e
