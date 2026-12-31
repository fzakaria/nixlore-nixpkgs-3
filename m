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
Message-ID: <20261231120121.MBJ5nG0DS8koDg9oAlTjivQiVrVqhbOAsLppF0qRRmk@z>

## Description of changes

The browser/office engine does not work: the build doesn't set the trust env vars, without which the browser is disabled in opencode-desktop.

Added three env vars with hashes to `opencode-desktop/package.nix` for x86_64 and aarch64 Linux; macOS and Windows don't need them.

The hashes come from the official opencode.ai indexes (for 2.7.0: `158.0.7-77`, `ENGINE_REVISION = 77`, and `0.5.1-15`, `OFFICE_ENGINE_REVISION = 15`):

- https://opencode.ai/update/api/latest/browser-engine/opencode
- https://opencode.ai/update/api/latest/office-engine/opencode

When bumping opencode, the hashes must be bumped together with the engine revisions. In a checkout of the opencode tag, run:

```sh
OPENCODE_CHANNEL=latest bash .github/release/engine-feed.sh --resolve-linux-pins x64
OPENCODE_CHANNEL=latest bash .github/release/engine-feed.sh --resolve-linux-pins arm64
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609798
base-commit: f757402e8e788b1244ece4473d52876e97bb2e1f
