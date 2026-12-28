From: "rkelly" <rkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencpn: 5.14.2 fails to build with LZ4 >= 1.11 (LZ4_compressHC2 removed)
Date: Mon, 28 Dec 2026 20:24:45 +0000
Message-ID: <608648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608648
X-GitHub-Login: rkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`opencpn 5.14.2` fails to build on nixpkgs unstable against LZ4 ≥ 1.11, which
removed the deprecated `LZ4_compressHC2()` API:

gui/src/gl_texture_mgr.cpp: In member function 'bool JobTicket::DoJob(const wxRect&)':
gui/src/gl_texture_mgr.cpp:565:11: error: 'LZ4_compressHC2' was not declared in this scope; did you mean 'LZ4_compress_HC'?
565 |           LZ4_compressHC2(src, (char *)compressed_data, csize, 4);
|           ^~~~~~~~~~~~~~~
|           LZ4_compress_HC

The build uses `-Werror`, so this is a hard failure.

### Expected behavior

`opencpn` builds successfully, as it did with the previous nixpkgs/LZ4.

### Additional context

Upstream OpenCPN already fixed this in [OpenCPN/OpenCPN#5539](https://github.com/OpenCPN/OpenCPN/issues/5539)
(commit [18680a6926428788bbb31bc7f3151bb1df60b13b](https://github.com/OpenCPN/OpenCPN/commit/18680a6926428788bbb31bc7f3151bb1df60b13b),
Nov 16 2026), but it's only on `master` — no release containing it yet (5.14.2
from Sep 2026 is still the latest tag).

Suggested fix: cherry-pick that commit into the nixpkgs derivation via `fetchpatch`
(it applies cleanly to the 5.14.2 source — I verified it builds locally). The patch
keeps the old call for LZ4 < 1.7 and uses `LZ4_compress_HC()` otherwise, so it's safe.

Working overlay in the meantime:
```nix
(final: prev: {
  opencpn = prev.opencpn.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      (final.fetchpatch {
        url = "https://github.com/OpenCPN/OpenCPN/commit/18680a6926428788bbb31bc7f3151bb1df60b13b.patch";
        hash = "sha256-U2MMn6w9Vx8sncZoZcn//59UOcH4Y5BpqKqbMrt6l7w=";
      })
    ];
  });
})
```
### Notify maintainers

@kragniz @lovesegfault

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261226.08188e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/g0d5ssnzkmilzbgshczxfd94vfh7cpza-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608648
