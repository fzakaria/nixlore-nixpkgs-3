From: "huaxel" <huaxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trufflehog: disable self-update without a wrapper flag
Date: Mon, 21 Dec 2026 13:53:45 +0000
Message-ID: <598500.c7914287203@nixpkgs.nixlore.dev>
In-Reply-To: <598500@nixpkgs.nixlore.dev>
References: <598500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598500#issuecomment-7914287203
X-GitHub-Login: huaxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction on waiting for `trufflesecurity/trufflehog#5636` and then drop the wrapper: `3.100.2` pins `overseer` v1.2.9, but removing `--no-update` still leaves three issues:

- Temp-file leak: cross-filesystem `mv` in `checkBinary()` leaves a 125 MB `overseer-<hex>` copy in `$TMPDIR`.
- Stderr noise: stdlib `log` emits `[updater parent] ... fetcher disabled.`, bypassing `--json` and `--log-level=-1`.
- Writable-store risk (untested): on writable stores, the fetcher can hit `oss.trufflehog.org/updates` and overwrite the binary in place.

Opened #605546 with a `makeWrapper --run` hook (per `@sarcasticadmin` preference) that prepends `--no-update` only when neither `--no-update` nor `--no-no-update` (which `kingpin` treats as the same bool flag) appears before `--`.
