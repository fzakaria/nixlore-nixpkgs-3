From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swaywardlock: init at 26.10.0-beta.4
Date: Tue, 29 Dec 2026 13:00:01 +0000
Message-ID: <608923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608923
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `swaywardlock`, a Wayland `ext-session-lock` screen locker from the `swayward-wm` family.

- Upstream: https://github.com/swayward-wm/swaywardlock
- Uses `rustPlatform.buildRustPackage`, `__structuredAttrs = true`, `strictDeps = true`, `versionCheckHook`, and `nix-update-script`.
- Installs shell completions, man page, config translators (`swaywardlock-swaylock-to-kdl`, `swaywardlock-hyprlock-to-kdl`), and validates example KDL configs during `postInstall`.
- Tested locally with `nix-build -A swaywardlock` (Linux `x86_64-linux`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608923
base-commit: 7f6ac4725f5ae37d3b1a095b6da27326a1ab34cd
