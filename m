From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon-cli: init at 9.22.2
Date: Sat, 22 Aug 2026 01:55:03 +0000
Message-ID: <553137.c5377217817@nixpkgs.nixlore.dev>
In-Reply-To: <553137@nixpkgs.nixlore.dev>
References: <553137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553137#issuecomment-5377217817
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822015503.nNr39K9hcSgzPZ_VqoiLHcyAJ1PGS1pf9Hb1xPBWPyM@z>

Bumped to 3.6.0 (skipped 3.3.0, 3.4.0, 3.5.0, 3.5.1).

 Changes since 3.2.2:
 - new dep: add-mcp@2.0.0
 - dropped: cli-table
 - bumped: @neon/sdk 2.0.0→2.1.0, @neon/config 1.0.0→1.0.1, @neon/config-runtime 1.0.0→1.0.1

 postPatch tweaks:
 - @neon-internals/env-core is back in devDeps at 0.0.1 (was absent in 3.2.2). Widened the strip from `0.0.0` to `0.0.` so future placeholder patch bumps don't break the build.
 - Switched `jq` → `node` one-liner. `jq` isn't in the npmDeps derivation's PATH; `node` is always there via `buildNpmPackage`.
