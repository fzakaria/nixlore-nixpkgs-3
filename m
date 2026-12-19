From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.11] playwright: 1.64.1 -> 1.65.2, python3Packages.playwright: 1.64.0 -> 1.65.3, playwright-mcp: 0.0.83 -> 0.0.84
Date: Sat, 19 Dec 2026 13:47:15 +0000
Message-ID: <604656.c7868219409@nixpkgs.nixlore.dev>
In-Reply-To: <604656@nixpkgs.nixlore.dev>
References: <604656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604656#issuecomment-7868219409
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Important security backport for `release-26.11` — Playwright bundles full browser binaries that often process untrusted web content (e.g., via `playwright-mcp`, `changedetection-io`, `linkwarden`), and this update brings multiple security-critical browser fixes plus a Darwin build fix:

- **Chromium `156.0.8078.4` → `159.0.8154.6`**:
  - Chrome `157.0.8103.50`: patches **`CVE-2026-125350`** (actively exploited in the wild) — [Chrome Releases](https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_018223192.html)
  - Chrome `157.0.8103.78`: 83 security fixes incl. Critical UAFs (`CVE-2026-126885`, `CVE-2026-126895`) — [Chrome Releases](https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_01744469280.html)
  - Chrome `158.0.8127.36`: 204 security fixes incl. Critical UAF/OOB write (`CVE-2026-130963`, `CVE-2026-131031`) — [Chrome Releases](https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_01699533288.html)
  - Chrome `158.0.8127.88`: Critical `CVE-2026-134401` — [Chrome Releases](https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_01734282054.html)
- **Firefox `157.0` → `159.0`**:
  - Firefox 158 ([MFSA 2026-106](https://www.mozilla.org/en-US/security/advisories/mfsa2026-106/)): 77 CVEs (31 High-severity)
  - Firefox 159 ([MFSA 2026-118](https://www.mozilla.org/en-US/security/advisories/mfsa2026-118/)): 167 CVEs (109 High-severity)
- **WebKit**: revision `2370` → `2388`
- **Playwright `1.64.1` → `1.65.2`**:
  - Patches critical `cross-spawn` advisory (`GHSA-ghv9-86vm-4v8m`, microsoft/playwright#44468)
  - Includes the Darwin build fix (`CHOKIDAR_USEPOLLING = true` to avoid `EMFILE` failures)
