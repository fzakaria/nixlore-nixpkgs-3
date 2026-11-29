From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] adguardexporter: init at 1.3.0
Date: Sun, 29 Nov 2026 21:59:16 +0000
Message-ID: <595249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595249
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129215916.k2oYNwoWpN1p2EnMlKveJYAsNXfxzxmZyMwfzvfwot0@z>

### What the package is

`adguardexporter` is a Prometheus exporter for AdGuard Home. It queries the HTTP API of AdGuard Home and provides metrics from it: statistics, status and counters from the query log. Every entry in the query log is counted exactly once, even if queries overlap in time.

GeoIP metrics are optional. For this, you specify your own GeoLite2-City database through the environment variable `GEOIP_DB`; it is not part of the package. Configuration is done exclusively through environment variables, there are no command line options.

* Upstream: https://github.com/znandev/adguardexporter
* License: MIT
* Language: Go
* Current release: v1.3.0 of 2026-11-06

### Distinction from #489129

#489129 proposes `prometheus-adguard-exporter` by henrywhitaker3. That is a different project, so the two PRs do not overlap. The package name `adguardexporter` matches the name of the repository and of the binary.

### Commits

#### `maintainers: add tioan`

My first maintainer entry, with `name`, `github` and `githubId`, without an email address. The commit changes nothing in packages. I am taking over the maintenance of the package.

#### `adguardexporter: init at 1.3.0`

* Built with `buildGoModule` and `finalAttrs`; the source is specified with `tag =` instead of `rev =`.
* `__structuredAttrs = true` is set because nixpkgs-vet requires it for new packages. It changes nothing in the result.
* `changelog` points to the `CHANGELOG.md` in the release tag.
* The unit tests and the end-to-end tests run during the build. The latter start the binary against a simulated AdGuard API on localhost and take about 95 seconds.
* `platforms = unix`.
* No `versionCheckHook`, because the binary has no `--version` switch.
* No NixOS module. If needed, that would be a separate PR.

### Tested

* Built with tests on aarch64-darwin, against master d0d9a6abf737.
* I last built x86_64-linux with the previous state (master 374677f8d2f6, before `__structuredAttrs`), not again with the current state.
* Started briefly: the program starts up and binds its port (default 9617).
* I have been using the package myself since 2026-11-07 as a local package together with AdGuard Home.

### AI assistance

This change was made with the assistance of Claude Code: the maintainer commit with Claude Opus 5.5, the package commit with Claude Opus 5.5 and Claude Sonnet 5.6. Both commits carry the matching `Assisted-by` trailer.

I wrote this description in German and machine-translated it into English with Claude Code.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595249
base-commit: 515ad50cabb3d6ec4a34021bc17bcd71178632e9
