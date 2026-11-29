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
Message-ID: <20261129215916.opdbj02IhdolgyWvlgFZN8INBXbgi37VfsyQBksDtW8@z>

### What the package is

`adguardexporter` is a Prometheus exporter for AdGuard Home. It reads the data through the HTTP API of AdGuard Home and provides it as metrics: statistics, status and counters from the query log. Every entry in the query log is counted exactly once, even if queries overlap in time.

Optionally, the exporter provides GeoIP metrics. For this, you add your own GeoLite2-City database via the environment variable `GEOIP_DB`. The database is not part of the package. The exporter is configured only through environment variables and has no command line options.

* Upstream: https://github.com/znandev/adguardexporter
* License: MIT
* Language: Go
* Current release: v1.3.0 from 2026-11-06

### Distinction from #489129

This exporter is a different project from the `prometheus-adguard-exporter` by henrywhitaker3 proposed in #489129. So the two PRs do not overlap. The package name `adguardexporter` follows the name of the repository and of the binary.

### Commits

#### `maintainers: add tioan`

I am adding myself as a maintainer for the first time, with `name`, `github` and `githubId`, without an email address. This commit contains no package changes. I am taking over the maintenance of the package.

#### `adguardexporter: init at 1.3.0`

* Built with `buildGoModule` and `finalAttrs`; the source is specified with `tag =` instead of `rev =`.
* `changelog` points to the `CHANGELOG.md` in the release tag.
* The tests run during the build, namely:
  * the unit tests;
  * the end-to-end tests. They start the binary against a simulated AdGuard API on localhost and take about 95 seconds.
* `platforms = unix`.
* There is no `versionCheckHook`, because the binary has no `--version` switch.
* There is no NixOS module. If there is demand, that would be a separate PR.

### Tested

* Built with tests on x86_64-linux and aarch64-darwin, against master 374677f8d2f6.
* Started briefly: the program starts and binds to its port (default 9617).
* I have been using the same build myself since 2026-11-07 as a local package together with AdGuard Home.

### AI assistance

This change was made with the assistance of Claude Code (Claude Opus 5.5). Both commits carry the corresponding `Assisted-by` trailer.

This description was written by me in German and machine-translated into English with Claude Code.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595249
base-commit: 515ad50cabb3d6ec4a34021bc17bcd71178632e9
