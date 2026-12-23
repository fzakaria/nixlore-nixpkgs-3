From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.6.6 -> 2.6.7
Date: Wed, 23 Dec 2026 10:22:45 +0000
Message-ID: <606322.c7988873223@nixpkgs.nixlore.dev>
In-Reply-To: <606322@nixpkgs.nixlore.dev>
References: <606322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606322#issuecomment-7988873223
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
error: Cannot build '/nix/store/hnaphqiaf8cmhqx4923gi7ly1fc19fdx-opencode-desktop-2.6.7.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/a73v2mzmv506gljq5adsiqj9ivn11c5s-opencode-desktop-2.6.7
       Last 25 log lines:
       >    Compiling rune-psychoscript v0.0.1 (https://github.com/anomalyco/rune?rev=591bc516d500b169855c176a50eab40f38c11dec#591bc516)
       >    Compiling opencode-desktop v0.0.1 (/build/source/packages/desktop/apps/desktop)
       >    Compiling rune-host v0.0.1 (https://github.com/anomalyco/rune?rev=591bc516d500b169855c176a50eab40f38c11dec#591bc516)
       >    Compiling rune-runtime-a11y v0.0.1 (https://github.com/anomalyco/rune?rev=591bc516d500b169855c176a50eab40f38c11dec#591bc516)
       >    Compiling rune-runtime-paint v0.0.1 (https://github.com/anomalyco/rune?rev=591bc516d500b169855c176a50eab40f38c11dec#591bc516)
       > error: failed to run custom build command for `terminal v0.0.1 (/build/source/packages/desktop/crates/terminal)`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/packages/desktop/target/release/build/terminal-347455a0db296232/build-script-entry` (exit status: 1)
       >   --- stdout
       >   cargo:rustc-check-cfg=cfg(terminal_wasm_guest)
       >   cargo:rerun-if-changed=build_support/entry.rs
       >   cargo:rerun-if-changed=build.rs
       >   cargo:rerun-if-changed=build_support.rs
       >   cargo:rerun-if-changed=build_support/cache.rs
       >   cargo:rerun-if-changed=build_support/command.rs
       >   cargo:rerun-if-env-changed=GHOSTTY_VT_LIB
       >   cargo:rerun-if-env-changed=GHOSTTY_VT_CACHE_DIR
       >   cargo:rerun-if-env-changed=GHOSTTY_SOURCE_DIR
       >   cargo:rerun-if-env-changed=GHOSTTY_ZIG_SYSTEM_DIR
       >   cargo:rerun-if-env-changed=ZIG
       >
       >   --- stderr
       >   terminal build: `zig build -Demit-lib-vt=true` timed out after 600.1s (limit 600s)
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/hnaphqiaf8cmhqx4923gi7ly1fc19fdx-opencode-desktop-2.6.7.drv
┏━ 1 Errors:
 ⋮
┃        >    Compiling rune-psychoscript v0.0.1 (https://github.com/anomalyco/rune?rev=591bc516d500b169855c176a50eab40f38c11dec#591bc516)
┃        >    Compiling opencode-desktop v0.0.1 (/build/source/packages/desktop/apps/desktop)
┃        >    Compiling rune-host v0.0.1 (https://github.com/anomalyco/rune?rev=591bc516d500b169855c176a50eab40f38c11dec#591bc516)
┃        >    Compiling rune-runtime-a11y v0.0.1 (https://github.com/anomalyco/rune?rev=591bc516d500b169855c176a50eab40f38c11dec#591bc516)
┃        >    Compiling rune-runtime-paint v0.0.1 (https://github.com/anomalyco/rune?rev=591bc516d500b169855c176a50eab40f38c11dec#591bc516)
┃        > error: failed to run custom build command for `terminal v0.0.1 (/build/source/packages/desktop/crates/terminal)`
┃        >
┃        > Caused by:
┃        >   process didn't exit successfully: `/build/source/packages/desktop/target/release/build/terminal-347455a0db296232/build-script-entry` (exit status: 1)
┃        >   --- stdout
┃        >   cargo:rustc-check-cfg=cfg(terminal_wasm_guest)
┃        >   cargo:rerun-if-changed=build_support/entry.rs
┃        >   cargo:rerun-if-changed=build.rs
┃        >   cargo:rerun-if-changed=build_support.rs
┃        >   cargo:rerun-if-changed=build_support/cache.rs
┃        >   cargo:rerun-if-changed=build_support/command.rs
┃        >   cargo:rerun-if-env-changed=GHOSTTY_VT_LIB
┃        >   cargo:rerun-if-env-changed=GHOSTTY_VT_CACHE_DIR
┃        >   cargo:rerun-if-env-changed=GHOSTTY_SOURCE_DIR
┃        >   cargo:rerun-if-env-changed=GHOSTTY_ZIG_SYSTEM_DIR
┃        >   cargo:rerun-if-env-changed=ZIG
┃        >
┃        >   --- stderr
┃        >   terminal build: `zig build -Demit-lib-vt=true` timed out after 600.1s (limit 600s)
┃        > warning: build failed, waiting for other jobs to finish...
┃        For full logs, run:
┃          nix log /nix/store/hnaphqiaf8cmhqx4923gi7ly1fc19fdx-opencode-desktop-2.6.7.drv
```

Maybe someone is able to run the `aarch64-linux` build without a timeout?
