From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lists: optimize compareLists and allUnique
Date: Thu, 24 Dec 2026 20:39:04 +0000
Message-ID: <606872.c8045705943@nixpkgs.nixlore.dev>
In-Reply-To: <606872@nixpkgs.nixlore.dev>
References: <606872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606872#issuecomment-8045705943
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an $O(n \log n)$ `allUnique` fast path for string lists (found by [nixperf](https://github.com/ryantm/nixperf) `PERF071`), using `builtins.groupBy builtins.unsafeDiscardStringContext` so strings with store-path context are handled safely without throwing.

### `allUnique` Multi-Size Benchmark (`nixperf profile`, baseline-subtracted)

| List Type & Size | GC Alloc Before | GC Alloc After | Delta | Thunks Delta |
| --- | ---: | ---: | ---: | ---: |
| Strings (`n=5`) | 2,112 B | 1 B | -100.0% | -97.4% |
| Strings (`n=50`) | 14,160 B | 1 B | -100.0% | -97.4% |
| Strings (`n=200`) | 243,616 B | 71,328 B | -70.7% | -97.4% |
| Strings (`n=500`) | 1,165,600 B | 112,800 B | -90.3% | -97.4% |
| Ints (`n=5..500`, fallback) | unchanged | unchanged | 0.0% | +1 thunk |
| Mixed (`n=5..500`, worst-case fallback) | unchanged | unchanged | 0.0% | +1 thunk |

Verified with `nix-instantiate --eval --strict --json lib/tests/misc.nix` (including new string/empty-string/empty-list `allUnique` tests).
