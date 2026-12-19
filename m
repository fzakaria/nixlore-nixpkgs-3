From: "NSArtem" <NSArtem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor: runtime closure leaks livekit-libwebrtc-dev (~218 MiB) via RPATH on Linux
Date: Sat, 19 Dec 2026 22:58:18 +0000
Message-ID: <604839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604839
X-GitHub-Login: NSArtem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
- Unstable (`27.05.20261216.23bf328`)

### Describe the bug
On Linux (`x86_64-linux`), the runtime closure of `zed-editor` (and `zed-editor.fhs`) pulls in `livekit-libwebrtc.dev` (~218.3 MiB NAR / ~251 MB on disk of C++ headers in `include/`) alongside the actual runtime library `livekit-libwebrtc.out` (~29.2 MiB).

### Steps to reproduce
```sh
nix path-info -sh $(nix-store -qR $(nix build --no-link --print-out-paths nixpkgs#zed-editor) | grep livekit-libwebrtc)
nix why-depends --precise nixpkgs#zed-editor nixpkgs#livekit-libwebrtc.dev
```

### Observed output
```text
/nix/store/xhgnyhik3l7kv0hfy417hz5xxyaqhfmm-zed-editor-1.32.0
└───libexec/.zed-editor-wrapped: …kcrx-glib-2.90.1/lib:/nix/store/5gjd9dvywnrizxfprpwkjjlnqif01zjv-livekit-libwebrtc-137-unstable-…
    → /nix/store/5gjd9dvywnrizxfprpwkjjlnqif01zjv-livekit-libwebrtc-137-unstable-2026-03-12-dev
```

Sizes:
- `livekit-libwebrtc-137-unstable-2026-03-12-dev`: **218.3 MiB** (almost entirely `include/`)
- `livekit-libwebrtc-137-unstable-2026-03-12`: **29.2 MiB** (`lib/`)

### Root cause
1. `pkgs/by-name/li/livekit-libwebrtc/package.nix` splits headers into `$dev` and libraries into `$out`, and creates `ln -s $out/lib $dev/lib` so `LK_CUSTOM_WEBRTC` can point to a single directory.
2. `pkgs/by-name/ze/zed-editor/package.nix` sets `LK_CUSTOM_WEBRTC = livekit-libwebrtc;` (which evaluates to `$dev`) and dynamically links `libwebrtc.so`.
3. On Linux, the linker records the un-dereferenced `${livekit-libwebrtc.dev}/lib` path in `RPATH` of `libexec/.zed-editor-wrapped`, defeating the `$out`/`$dev` split and keeping ~218 MiB of C++ headers in the runtime closure.

### Expected behavior
`zed-editor` should only reference `${lib.getLib livekit-libwebrtc}/lib` at runtime, not `livekit-libwebrtc.dev`.

### Possible fix
In `pkgs/by-name/ze/zed-editor/package.nix` (Linux):
- Either patch `webrtc-sys-*/build.rs` to pass `${lib.getLib livekit-libwebrtc}/lib` in `cargo:rustc-link-search`, or rewrite the RPATH entry in `postFixup` to replace `${livekit-libwebrtc.dev}/lib` with `${lib.getLib livekit-libwebrtc}/lib` via `patchelf`.
- Optionally add `disallowedReferences = [ (lib.getDev livekit-libwebrtc) ];` to prevent regressions.

### Notify maintainers
@niklaskorz @GaetanLepage @mjm @schembriaiden @WeetHet

### Metadata
- system: `x86_64-linux`
- package: `zed-editor-1.32.0`, `livekit-libwebrtc-137-unstable-2026-03-12`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604839
