From: "NSArtem" <NSArtem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor: runtime closure leaks livekit-libwebrtc-dev (~589 MiB) via RUNPATH on Linux
Date: Sat, 19 Dec 2026 22:58:18 +0000
Message-ID: <604839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604839
X-GitHub-Login: NSArtem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225818.HE33V7csOmYghLv0KN9QK8wsaDNTMPtxzjQ3Jen7kx8@z>

### Nixpkgs version
- Unstable (`27.05.20261216.23bf328`)

### Describe the bug
On Linux (`x86_64-linux`), the runtime closure of `zed-editor` (and `zed-editor.fhs`) pulls in `livekit-libwebrtc.dev` (**218.3 MiB** NAR / ~251 MiB on disk of C++ headers in `include/`) instead of referencing only `livekit-libwebrtc.out` (**29.2 MiB**).

Because `livekit-libwebrtc.dev` also installs `desktop_capture.ninja` and `webrtc.ninja` containing `-isystem` paths to `glib-dev`, `pipewire-dev`, `libglvnd-dev`, and `libdrm-dev`, this leak transitively pulls in **88 extra store paths** (`python3`, `ffmpeg-headless`, `pipewire`, `gstreamer`, `bluez`, `libcamera`, `glibc-dev`, `linux-headers`, etc.), bloating `zed-editor`'s 1.4 GiB runtime closure by **589.3 MiB** (>40% of the entire closure).

### Steps to reproduce
```sh
nix path-info -sSh $(nix-store -qR $(nix build --no-link --print-out-paths nixpkgs#zed-editor) | grep livekit-libwebrtc)
nix why-depends --precise nixpkgs#zed-editor nixpkgs#livekit-libwebrtc.dev
```

### Observed output
```text
/nix/store/xhgnyhik3l7kv0hfy417hz5xxyaqhfmm-zed-editor-1.32.0
└───libexec/.zed-editor-wrapped: …kcrx-glib-2.90.1/lib:/nix/store/5gjd9dvywnrizxfprpwkjjlnqif01zjv-livekit-libwebrtc-137-unstable-…
    → /nix/store/5gjd9dvywnrizxfprpwkjjlnqif01zjv-livekit-libwebrtc-137-unstable-2026-03-12-dev
```

Sizes (NAR / closure):
- `livekit-libwebrtc-137-unstable-2026-03-12-dev`: **218.3 MiB** NAR / **983.0 MiB** closure
- `livekit-libwebrtc-137-unstable-2026-03-12` (`out`): **29.2 MiB** NAR / **346.7 MiB** closure
- Net reduction in `zed-editor` runtime closure if `dev` is replaced by `out`: **589.3 MiB (88 store paths)**

### Root cause
1. `pkgs/by-name/li/livekit-libwebrtc/package.nix` splits headers into `$dev` and libraries into `$out`, and creates `ln -s $out/lib $dev/lib` so `LK_CUSTOM_WEBRTC` can point to a single directory.
2. `pkgs/by-name/ze/zed-editor/package.nix` sets `LK_CUSTOM_WEBRTC = livekit-libwebrtc;` (which evaluates to `$dev`) and dynamically links `libwebrtc.so`.
3. On Linux, Nix's `ld-wrapper` does not dereference symlinks inside `/nix/store/`, so `${livekit-libwebrtc.dev}/lib` gets recorded in `DT_RUNPATH` of `libexec/.zed-editor-wrapped` (and survives `patchelf --shrink-rpath` because `libwebrtc.so` is found via the symlink). This is the only reference to `livekit-libwebrtc.dev` in `zed-editor`, and it defeats the `$out`/`$dev` split.

### Expected behavior
`zed-editor` should only reference `${lib.getLib livekit-libwebrtc}/lib` at runtime, not `livekit-libwebrtc.dev`.

### Possible fix
In `pkgs/by-name/ze/zed-editor/package.nix` (Linux):
- Patch `webrtc-sys-*/build.rs` in `postPatch` (which is already patched there) so `cargo:rustc-link-search=native=...` points to `${lib.getLib livekit-libwebrtc}/lib` instead of `$LK_CUSTOM_WEBRTC/lib` (alternatively, rewrite the `RUNPATH` entry via `patchelf` in `postFixup` before `wrapProgram`).
- Add `disallowedReferences = [ (lib.getDev livekit-libwebrtc) ];` to prevent regressions.

### Notify maintainers
@niklaskorz @GaetanLepage @mjm @schembriaiden @WeetHet

### Metadata
- system: `x86_64-linux`
- package: `zed-editor-1.32.0`, `livekit-libwebrtc-137-unstable-2026-03-12`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604839
