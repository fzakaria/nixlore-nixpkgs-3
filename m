From: "bubuntux" <bubuntux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunar-archive-plugin: discover .tap wrappers from archive manager prefix
Date: Sun, 27 Dec 2026 16:15:11 +0000
Message-ID: <608118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608118
X-GitHub-Login: bubuntux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`tap_backend_mime_wrapper()` in `thunar-archive-plugin` only checks its own compile-time `LIBEXECDIR/thunar-archive-plugin/%s.tap`. Archive managers that ship their own `.tap` wrapper (such as `xarchiver`) install it under their own Nix store prefix (`<xarchiver>/libexec/thunar-archive-plugin/xarchiver.tap`), so Thunar fails with `"No suitable archive manager found"`.

This patch adds a fallback in `tap_backend_mime_wrapper()` when no wrapper exists in `LIBEXECDIR`: it resolves `realpath()` on the handler's `.desktop` file (`g_desktop_app_info_get_filename()`) and checks `<prefix>/libexec/thunar-archive-plugin/%s.tap`.

This works regardless of whether the archive manager is installed via `environment.systemPackages`, `home.packages`, `nix profile`, or `programs.thunar.plugins`, and adds no extra runtime dependencies to `thunar-archive-plugin`.

Fixes #248192

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested `nix-build -A thunar-archive-plugin` and `thunar.override { thunarPlugins = [ thunar-archive-plugin ]; }`
- [x] Verified runtime references (no added dependencies) and linked symbols (`g_desktop_app_info_get_filename`, `realpath`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608118
base-commit: 110840b58d6acc3ad65bbbe1647dc9daa0b6d823
