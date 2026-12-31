From: "Luvrok" <Luvrok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode-desktop: pin browser and office engine trust hashes on Linux
Date: Thu, 31 Dec 2026 12:01:21 +0000
Message-ID: <609798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609798
X-GitHub-Login: Luvrok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

On Linux the in-app browser and office engines of `opencode-desktop` are disabled at runtime: `packages/desktop/crates/browser-pane/src/source.rs` reads `OPENCODE_BROWSER_ENGINE_TRUST` / `OPENCODE_BROWSER_CEF_TRUST` via `option_env!`, and on Linux `DEV_TRUST` is `""`, so `configured()` is false, the engine status stays `Failed(NotPublished)` and the browser pane never starts. `packages/desktop/features/office/src/engine/source.rs` does the same with `OPENCODE_OFFICE_ENGINE_TRUST`.

Upstream's Linux desktop build exports all three (`.github/workflows/_build-desktop.yml`), resolving the sha256 values from the engine indexes with `.github/release/engine-feed.sh --resolve-linux-pins`. These pins are the package's own trust check (Linux engine archives are unsigned): without them the feature is disabled rather than running unchecked.

For 2.7.0 the accepted revisions are `ENGINE_REVISION = 77` (browser `158.0.7-77`) and `OFFICE_ENGINE_REVISION = 15` (office `0.5.1-15`). The hashes are the `linux-x64` / `linux-arm64` targets of those entries in:

- https://opencode.ai/update/api/latest/browser-engine/opencode
- https://opencode.ai/update/api/latest/office-engine/opencode

Only Linux needs pins; macOS and Windows use publisher trust. When bumping opencode, the engine version in the index (`<cef-version>-<ENGINE_REVISION>`) changes together with the revision from the tag (`packages/desktop/crates/browser-pane/src/installer.rs`, `packages/desktop/features/office/src/engine/installer.rs`); previous revisions stay in the index `metadata.history`, and `engine-feed.sh --resolve-linux-pins <arch>` prints the values for the tag. The hashes in the comment above the env entries need to be bumped together with those revisions.

Built and ran with the same override on 2.6.7.

As discussed in #609510, the author of that bump PR suggested opening this as a separate PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609798
base-commit: f757402e8e788b1244ece4473d52876e97bb2e1f
