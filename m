From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs implicit global configuration file is an hidden source of non reproducibility
Date: Sun, 02 Jun 2019 14:38:04 +0000
Message-ID: <62513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62513
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Implicitly, when we import a nixpkgs clone, using `nixpkgs = import (tarballOfNixpkgs) {}` and without providing a `config` or `overlays` attribute, `nixpkgs` implicitly loads a global configuration file. See: https://github.com/NixOS/nixpkgs/blob/fc277721f0aca26bb1753aadc60deb4fda64d326/pkgs/top-level/impure.nix#L29-L73

This can lead to hermeticity issues if the global configuration contains `packageOverrides` or some other settings which have an impact on the final build.

This behavior is enabled by default in `nixpkgs`.

I understand the reasons to get it by default when using the "global" `<nixpkgs>` package, for example when using `nix-env -i` or `nix-shell` in a directory without `default.nix`.

Could it be possible to insert a new attribute to nixpkgs, such as `useGlobalConfiguration`, which will default to `false` and will be overrode to `true` by tools such as `nix-env` or `nix-shell` in the right context?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62513
