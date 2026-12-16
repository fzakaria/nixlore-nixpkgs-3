From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guacamole-server: fix FreeRDP 3 plugin loading
Date: Wed, 16 Dec 2026 04:00:36 +0000
Message-ID: <603047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603047
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`guacamole-server` installs its FreeRDP virtual channel plugins (`libguac-common-svc-client.so`, `libguacai-client.so`) into `$out/lib` and wraps `guacd` with `--prefix LD_LIBRARY_PATH ":" $out/lib`.

However, `freerdp` 3 defaults to `WITH_ABSOLUTE_PLUGIN_LOAD_PATHS=ON` on Linux, causing `libfreerdp-client3.so.3` to look for plugins strictly under its own immutable store path (`${freerdp}/lib/freerdp3/`) and ignore `LD_LIBRARY_PATH`. As a result, `guacd` fails to load `guac-common-svc` on every RDP connection, breaking both audio output (`rdpsnd`) and device/drive/printer redirection (`rdpdr`):

```text
WARNING: Cannot create static channel "rdpdr": failed to load "guac-common-svc" plugin for FreeRDP.
WARNING: Support for the RDPDR channel (device redirection) could not be loaded. Drive redirection and printing will not work. Sound MAY not work.
WARNING: Cannot create static channel "rdpsnd": failed to load "guac-common-svc" plugin for FreeRDP.
WARNING: Support for the RDPSND channel (audio output) could not be loaded. Sound will not work. Drive redirection and printing MAY not work.
```

This PR disables `WITH_ABSOLUTE_PLUGIN_LOAD_PATHS` for the `freerdp` dependency used by `guacamole-server` so that FreeRDP 3 resolves `libguac-common-svc-client.so` and `libguacai-client.so` via `LD_LIBRARY_PATH`.

> **Note for reviewers:** I scoped the `WITH_ABSOLUTE_PLUGIN_LOAD_PATHS=false` override to `guacamole-server` to avoid rebuilding unrelated `freerdp` dependents. Please let me know if you prefer setting `WITH_ABSOLUTE_PLUGIN_LOAD_PATHS = false` directly in `pkgs/by-name/fr/freerdp/package.nix` instead so only one `freerdp` derivation is built.

## Things done

- Built `guacamole-server` (`1.6.0-unstable-2026-08-16` with `freerdp` 3.34.0) via `nix-build -A guacamole-server` on `x86_64-linux`.
- Tested on NixOS (`x86_64-linux`) with `services.guacamole-server` connecting over RDP to `gnome-remote-desktop` 49.3.
- Verified `guacd` no longer logs `failed to load "guac-common-svc" plugin for FreeRDP`, successfully opens `rdpsnd`, and logs `Accepted format: 16-bit PCM with 2 channels at 44100 Hz`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603047
base-commit: 10fc1626293f5cd9b6524aff55a3f6d215a5935d
