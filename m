From: "mfairley" <mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fleet: 4.96.1 -> 5.0.1
Date: Wed, 30 Dec 2026 20:21:19 +0000
Message-ID: <605289.c8233526788@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289#issuecomment-8233526788
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse Good catch, thanks! `yarnConfigHook` was still pulling in `yarn` built against default `nodejs` (now `nodejs_26`).

I pushed three follow-up commits:
- Pin `yarn` inside `yarnConfigHook` to `nodejs_24`
- Pass `--offline` to `yarn` in `frontend.preBuild` to clear the offline warning
- Skip `TestInitLicense/dev_license` via `checkFlags` — Fleet's hardcoded dev JWT in `cmd/fleet/serve.go` expired today (2026-12-30), and skipping that subtest avoids periodic time-bomb test failures on future rebuilds

Verified both `fleet` and `fleetctl` build cleanly and pass `checkPhase` and `versionCheckPhase`.
