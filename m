From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_dprint-plugins.dprint-plugin-markdown_0.20.?= =?utf-8?q?0_=E2=86=92_0.25.0?=
Date: Sat, 19 Dec 2026 21:32:27 +0000
Message-ID: <568748.c7875073582@nixpkgs.nixlore.dev>
In-Reply-To: <568748@nixpkgs.nixlore.dev>
References: <568748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568748#issuecomment-7875073582
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanirithvij, are you still planning to work on this? If not, I'm happy to open a PR. Two small fixes should get the update bot working again, and both follow patterns already used in Nixpkgs.

**1. Give each plugin its own `meta.position`**

`update.nix` and the bot drop a package when another shares its `updateScript` and `meta.position` ([`update.nix#L70-L81`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix#L70-L81)). Because every plugin uses `./update-plugins.py` and gets its position from `inherit description` in `default.nix`, only `dprint-plugin-biome` ever gets queued, as rhendric pointed out in nix-community/nixpkgs-update#571.

Adding `pos` in `mkDprintPlugin` fixes that:
```nix
mkDprintPlugin =
  args@{ url, hash, pname, version, ... }:
  stdenv.mkDerivation (finalAttrs: {
    # Give each plugin its own meta.position, so update.nix doesn't treat them as one package
    pos = builtins.unsafeGetAttrPos "pname" args;
    # ...
```
Each plugin then points to its own file (like `dprint-plugin-toml.nix`), and `pos` isn't passed to the builder, so no output hashes change.

**2. Use `treefmt` instead of `nixfmt` in `update-plugins.py`**

Since 98169225ad, `update.nix` runs update scripts in the Nixpkgs dev shell (`shell.nix`), which has `treefmt` but not a bare `nixfmt`. Commit b68cc636d3 dropped `nixfmt` from this script's shebang and says `treefmt` should be used instead. So the script should run `treefmt <file>` on each file it writes instead of piping through `nixfmt`.

Tested on a current `master` checkout:

- `nix-shell maintainers/scripts/update.nix --argstr path dprint-plugins` now lists all 14 plugins instead of only `dprint-plugin-biome`.
- Updating `dprint-plugin-markdown` through `update.nix` previously failed with exit code 127 (`nixfmt` not found). Now it updates to 0.31.1, builds (including the dprint install check), and leaves `treefmt --ci` clean with no changes.
- Unchanged plugins keep the same `.drv` paths, so `pos` doesn't trigger any rebuilds.

Once this lands, the bot can open PRs for outdated plugins. I'd also include the current version bumps as separate commits in the PR to close this issue.
