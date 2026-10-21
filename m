From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1
Date: Wed, 21 Oct 2026 13:23:43 +0000
Message-ID: <561724.c6317179325@nixpkgs.nixlore.dev>
In-Reply-To: <561724@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724#issuecomment-6317179325
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021132343.a4DF3NTFWtPlIwfOXMbHkW4zxZ7DtbfqQX7MpApdOH0@z>

Thanks for working on this. 1.5.0 was released on 30 Sep (tag `fada664`) and now contains this work, so `22b1ed1` is a pre-release tree three weeks older than the stable tag:

- `src/server/drm_capturer.rs`, `src/ipc/drm.rs`, `libs/scrap/src/common/drmtap_dl.rs`
- the `drm` / `drm-wake` cargo features in `Cargo.toml` (`drm-wake = ["drm"]`)
- upstream's own separate `rustdesk-unattended-wayland` build job in `.github/workflows/flutter-build.yml` (built via `build.py … --drm`)

Would you consider rebasing the variant onto `1.5.0`? Since the tag is already packaged in nixpkgs, most of the duplicated files can go away: `version`, `src`, `cargoDeps`, `pubspecLock` and `gitHashes` can all be inherited from `rustdesk-flutter`, leaving only what actually differs — `cargoBuildFeatures = [ "drm" "drm-wake" ]`, `libdrmtap`, the `drmtap_dl.rs` path substitution, the wrapper, and the tests.

Two details on rebase:

- upstream's libdrmtap pin moved: `build.py` now has `LIBDRMTAP_SHA_PINNED = '95d4d74549631aa5c39461300acfd2e106583cc9'` (v0.5.8), while this PR packages 0.5.4 (`5da68a3`).
- the same `extended_text` mismatch you patch around exists in the main package too: upstream pins `14.0.0` while the shipped lock has `15.0.2`, so keeping your `substituteInPlace` on `pubspec.yaml` is the right call.

On naming: upstream calls the artifact `rustdesk-unattended-wayland`, so `rustdesk-flutter-unattended-wayland` would describe it better than `-nightly` once it is built from a stable tag.
