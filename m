From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [18.03]: rustc fails to compile
Date: Thu, 12 Apr 2018 09:40:45 +0000
Message-ID: <38834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I noticed this would happen in the git branch of release-18.03 too, but the channel just updated and I thought that issue would be gone.
Unfortunately, a similar issue still lurks that stops the entire system upgrade.
`error: Could not compile ``cssparser``.`
`warning: build failed, waiting for other jobs to finish...`
`error: build failed`


`command did not execute successfully: "/nix/store/y10wy2dns8k33r3nzpgl1z035s16866s-rustc-bootstrap-1.23.0/bin/cargo" "build" "--target" "i686-unknown-linux-gnu" "--release" "--frozen" "--manifest-path" "/tmp/nix-build-rustc-1.24.0.drv-0/rustc-1.24.0-src/src/tools/rustdoc/Cargo.toml"
expected success, got: exit code: 101`


`failed to run: /tmp/nix-build-rustc-1.24.0.drv-0/rustc-1.24.0-src/build/bootstrap/debug/bootstrap build
Build completed unsuccessfully in 0:26:08
make: *** [Makefile:22: all] Error 1`
`builder for '/nix/store/0q2379wyyjz29v2i73v3mds34vqmbql1-rustc-1.24.0.drv' failed with exit code 2`
`cannot build derivation '/nix/store/amcslfj73zjzhhj9bcx5869gnxdvwpv0-librsvg-2.42.2.drv': 1 dependencies couldn't be built`
`cannot build derivation '/nix/store/d1dsy55sv7plc4phj7sa2prqqwyk3c9c-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built`
`cannot build derivation '/nix/store/4h3i5fign3xa2jr2x9rhd7n7mry2ynzp-wine-wow-3.3.drv': 1 dependencies couldn't be built`
`cannot build derivation '/nix/store/f2p6icy6drwx5vs5q67vy8jbgb4z058j-system-path.drv': 1 dependencies couldn't be built`
`cannot build derivation '/nix/store/n10f8hhygbjqikmz7z4g7ba10ijzi8yb-nixos-system-okinan-18.03.131950.1c52531bbe9.drv': 1 dependencies couldn't be built`
`error: build of '/nix/store/n10f8hhygbjqikmz7z4g7ba10ijzi8yb-nixos-system-okinan-18.03.131950.1c52531bbe9.drv' failed`

### Steps to reproduce
Attempt a system upgrade with updated channels as usual.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.03.git.40fd490 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38834
