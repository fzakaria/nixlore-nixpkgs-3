From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.9.1
Date: Sat, 26 Dec 2026 03:16:29 +0000
Message-ID: <607257.c8083299499@nixpkgs.nixlore.dev>
In-Reply-To: <607257@nixpkgs.nixlore.dev>
References: <607257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607257#issuecomment-8083299499
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While checking this update, I collected the open `1.severity: security` issues with affected ranges below 3.9.1. Updating master to 3.9.1 should cover the mainline reports below. Some of the individual CVE issues overlap with the tracker issues.

### Nixpkgs security tracker

- `< 3.9.0`: #606432, #603675, #600774
- `< 3.9.0-alpha.14`: #599438
- `< 3.8.12`: #599259
- `< 3.8.11`: #599412, #596621, #594105
- `< 3.8.10`: #596620, #590413, #588134
- `< 3.8.7`: #579129
- `< 3.8.6`: #573663
- `< 3.8.5`: #569840, #564878
- `< 3.8.4`: #567651, #564491

### Individual CVE issues

- #587342 — CVE-2026-126776, path traversal via MCP `web_fetch`
- #580536 — CVE-2026-118680, path traversal via `GLOBALROOT`
- #584438 — CVE-2026-123492, nil pointer dereference DoS via MCP `resources/read`
- #568140 — CVE-2026-101092, information disclosure via `getCurrentAttrViewImages`
- #568136 — CVE-2026-101091, SQL injection via block query embed
- #570422 — CVE-2026-105205, information disclosure via `getDocInfo` and `getDocsInfo`

### Stable branches

These issues also list current stable branches as affected, including `3.7.3` on `release-26.05` and `3.8.2` on `release-26.11`. This PR only updates master, so stable backports will still be needed. #579133 specifically tracks fixes needed for stable.
