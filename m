From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_11: 11.27.0 -> 11.29.1
Date: Tue, 22 Dec 2026 02:40:39 +0000
Message-ID: <604673.c7934678142@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7934678142
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222024039.HEfyfoK_fI6oX511zPeUapUhu7KFOTv98T3odIwmXng@z>

@Scrumplex Regarding the Readest build failure:

Readest is a monorepo containing multiple JavaScript projects, including a bundled database plugin (Turso), which uses an older version of `@tauri-apps/api`.

In our Nixpkgs build, Tauri's automatic frontend discovery incorrectly picks up the Turso plugin instead of the actual Readest frontend. This previously went unnoticed due to a bug in `pnpm list`.

I reproduced the following behaviour with both pnpm versions:

- With pnpm 11.27.0, `pnpm list` returns all workspace projects. Tauri only evaluates the first entry, which is the monorepo root. Since it doesn't declare any Tauri dependencies, the version check effectively gets skipped.
- Starting with [pnpm 11.28.0](https://github.com/pnpm/pnpm/releases/tag/v11.28.0), `pnpm list` was [fixed](https://github.com/pnpm/pnpm/pull/15522) to only return the current package unless `--recursive` or a filter is specified. As a result, Tauri now compares the Turso plugin's API version (2.10.1) against Readest's Rust version (2.11.5), causing the build to fail.

Once the correct frontend is selected, three additional version mismatches become apparent because Readest's CEF fork pins older Rust plugin versions than their JavaScript counterparts.

I've addressed both issues in #604890 by explicitly setting `TAURI_FRONTEND_PATH` and allowing the version mismatches after verifying the differences between the affected JavaScript packages.

This should allow Readest to build with pnpm 11.29.1 without requiring a separate pin.

If #604890 lands first, the Readest-specific pin could be dropped from this PR. Otherwise, I'll adjust my PR accordingly.
