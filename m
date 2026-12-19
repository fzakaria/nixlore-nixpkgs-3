From: "TMLoew" <TMLoew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.canvasapi: 3.6.0 -> 3.7.0
Date: Sat, 19 Dec 2026 14:32:11 +0000
Message-ID: <604631.r6424203964@nixpkgs.nixlore.dev>
In-Reply-To: <604631@nixpkgs.nixlore.dev>
References: <604631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604631#pullrequestreview-6424203964
X-GitHub-Login: TMLoew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219143211.RUpyAfL83kOeyX35Kbn0Q8-9ybmsKkKtE53l5xbF5Cg@z>

Approved.

Tested on aarch64-darwin (macOS 26) and x86_64-linux (NixOS unstable):

- `python313Packages.canvasapi` and `python314Packages.canvasapi` from 81c39f2: all four builds succeed, 1112 tests pass for each.
- Upstream v3.6.0...v3.7.0: exceptions now carry `status_code` and `response`; no dependency changes, so nothing else in the expression needs updating.
- Downstream (canvas-kit): its test suite passes against 3.7.0, and a read-only course listing against a live Canvas instance works.

LGTM.

Tested with the help of Claude Code; I reviewed the results.

Reviewed-by: TMLoew <TMLoew@users.noreply.github.com>
