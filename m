From: "Luvrok" <Luvrok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: pin browser and office engine trust hashes on Linux
Date: Thu, 31 Dec 2026 13:04:14 +0000
Message-ID: <609798.c8254752672@nixpkgs.nixlore.dev>
In-Reply-To: <609798@nixpkgs.nixlore.dev>
References: <609798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609798#issuecomment-8254752672
X-GitHub-Login: Luvrok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To the question above: they are bumped when upstream changes the engine versions:

- `OPENCODE_BROWSER_ENGINE_TRUST` when `ENGINE_REVISION` in `packages/desktop/crates/browser-pane/src/installer.rs` changes;
- `OPENCODE_BROWSER_CEF_TRUST` when the CEF version in `packages/desktop/apps/browser-engine/Cargo.lock` changes;
- `OPENCODE_OFFICE_ENGINE_TRUST` when `OFFICE_ENGINE_REVISION` in `packages/desktop/features/office/src/engine/installer.rs` changes.

None of these change on every release, only when the browser/office engines are rebuilt. The new versions are published in the two engine indexes, so an updater can pick up the values by running `.github/release/engine-feed.sh --resolve-linux-pins x64|arm64` from `${opencode.src}` (with `OPENCODE_CHANNEL=latest`) and writing them into the JSON.

The `engine-pins.json` + `lib.importJSON` + `passthru.updateScript` idea sounds good. I'll move the pins there and make the updater run the script from `${opencode.src}` for `x86_64-linux` and `aarch64-linux` and update the hashes with `jq`.
