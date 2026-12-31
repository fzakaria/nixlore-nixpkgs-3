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
Message-ID: <20261231120121.mpBw4JQddBW-QF_cYSc2r1sgQTBDqDdQ3EyfmzXQolI@z>

## Description of changes

The browser/office engine does not work: the build doesn't set the trust env vars, without which the browser is disabled in opencode-desktop.

Added three env vars with hashes to `opencode-desktop/package.nix` for x86_64 and aarch64 Linux; macOS and Windows don't need them.

The hashes come from the official opencode.ai indexes (for 2.7.0: `158.0.7-77`, `ENGINE_REVISION = 77`, and `0.5.1-15`, `OFFICE_ENGINE_REVISION = 15`):

- https://opencode.ai/update/api/latest/browser-engine/opencode
- https://opencode.ai/update/api/latest/office-engine/opencode

When bumping opencode, the hashes must be bumped together with the revision. Older revisions are in the indexes' `metadata.history`, and upstream `engine-feed.sh --resolve-linux-pins <arch>` prints the values for an opencode tag. Current values can be printed with:
```sh
curl -s https://opencode.ai/update/api/latest/browser-engine/opencode | jq -r '.version, (.metadata.targets | to_entries[] | select(.key|test("^linux-(x64|arm64)-(wrapper|cef)$")) | "\(.key) \(.value.sha256)")'
curl -s https://opencode.ai/update/api/latest/office-engine/opencode | jq -r '.version, (.metadata.targets | to_entries[] | select(.key|test("^linux-(x64|arm64)$")) | "\(.key) \(.value.sha256)")'

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609798
base-commit: f757402e8e788b1244ece4473d52876e97bb2e1f
