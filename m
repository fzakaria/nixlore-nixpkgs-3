From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules, lib.options, lib.types: eliminate O(n^2) option and type merges
Date: Thu, 24 Dec 2026 20:39:04 +0000
Message-ID: <606875.c8045706352@nixpkgs.nixlore.dev>
In-Reply-To: <606875@nixpkgs.nixlore.dev>
References: <606875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606875#issuecomment-8045706352
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added follow-up hot-loop optimizations uncovered by [nixperf](https://github.com/ryantm/nixperf) (`PERF057`, `PERF068`):

- `lib/options.nix` (`optionAttrSetToDocList'` & `showDefs`): inline `if ... then ... else { }` / `[ ]` instead of 5 `optionalAttrs`/`optionals`/`optional` calls per NixOS option.
- `lib/types.nix` (`attrTag.substSubModules`): replace `opt // (optionalAttrs (tagsWithNewTypes ? ${tag}) { ... })` with `if tagsWithNewTypes ? ${tag} then opt // { ... } else opt` (also skips no-op `// {}`).
- `lib/modules.nix` (`mkMergedOptionModule`): fuse `filter (x: x != "") (map (... optionalString ...) from)` into single-pass `concatMap` (also skips `getAttrFromPath f options` when unset).
- `lib/modules/generic/meta-maintainers.nix`: inline `{ name = file; inherit value; }` instead of `lib.nameValuePair`.

### Multi-Size Benchmarks (`nixperf profile`, baseline-subtracted)

| Site | `n=50` Alloc | `n=500` Alloc | `n=2000` Alloc | Thunks Delta |
| --- | ---: | ---: | ---: | ---: |
| `lib/options.nix` (`optionAttrSetToDocList'`) | -35.9% | -30.1% | -30.1% | -63.8% to -99.9% |
| `lib/types.nix` (`attrTag.substSubModules`) | -28.9% | -29.3% | -20.6% | -57.1% to -99.5% |
| `meta-maintainers.nix` (`nameValuePair`) | -24.0% | -4.4% | -14.9% | -28.3% to -99.8% |

Verified: `lib/tests/misc.nix` (`[]`) and `bash lib/tests/modules.sh` (415 Pass / 0 Fail).
