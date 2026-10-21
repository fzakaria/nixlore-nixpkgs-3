From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emgucv, uvtools: 5.1.0, 7.2.4
Date: Wed, 21 Oct 2026 16:21:32 +0000
Message-ID: <576909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576909
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021162132.xSbJ2A6SgjnWSW4QJc5YZUklTpQYmiu1IzTA9IULd6Q@z>

Updates EmguCV to 5.1.0 and UVtools to 7.2.4 (initially 7.1.0; bumped to 7.1.2, 7.2.1 and then 7.2.4, which requires Emgu.CV 5.1.0).

- `emgucv`: 4.13.0 -> 5.1.0, via its `passthru.updateScript`, which moves the pinned opencv submodule along with the tag.
- `uvtools`: 7.0.3 -> 7.2.4. Upstream moved to .NET 11, so the package now uses `sdk_11_0` / `runtime_11_0`. The prebuilt Emgu.CV runtime reference changed from `ubuntu-24.04-x64` to `ubuntu-26.04-x64`; the `postPatch` regex that strips it now matches any Ubuntu release, so the package keeps using libcvextern.so built from source by emgucv. `sdk_10_0` stays in the combined SDK packages so that the .NET 10 `App.Ref` packs come from the SDK instead of `deps.json`, which fixes the evaluation warnings that failed CI. NuGet lockfile regenerated.

Tested on x86_64-linux:
- `nix-build -A emgucv` (includes cvextern_test)
- `nix-build -A uvtools` (7.2.4: 605 upstream tests pass, `UVtoolsCmd --version` reports 7.2.4)
- `nixpkgs-review rev HEAD --package emgucv --package uvtools`: 2 packages built
- `ci/nixpkgs-vet.sh master origin`: passes

AI assistance disclosure: Codex (GPT-5) assisted with the original 5.0.0 / 7.1.0 update. Claude Code (claude-opus-5-5) did the bumps to 7.1.2 and 7.2.1 (emgucv 5.1.0, .NET 11, regenerated deps.json), and Claude Code (claude-opus-5-6) did the bump to 7.2.4 and the evaluation warning fix and re-ran the checks above; all are recorded as `Assisted-by:` trailers on the commits.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576909
base-commit: 60c7000be43b5a44569b60beb959b290796df5af
