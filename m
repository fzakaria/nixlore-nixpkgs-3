From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Wed, 02 Dec 2026 10:25:41 +0000
Message-ID: <595660.c7342453588@nixpkgs.nixlore.dev>
In-Reply-To: <595660@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#issuecomment-7342453588
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202102541.Ajw7OSYlXwUCBi4BktLhZsuMdXMJD6XmJ4syPbtSvTE@z>

`npb` output with an overlay to run all of `tests.fetchgit`:

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · d9479961b0aad699cf4ab2f6b5b4d8751dabeaea → 59b1cd211e49e3bde040d88a5aaa4a5b2a5d6237
```sh
npb --overlay 'final: prev: { emptyFile = prev.emptyFile.overrideAttrs (prevAttrs: { passthru = prevAttrs.passthru or { } // { tests = prev.tests.fetchgit; }; }); }' -p emptyFile -s aarch64-linux --base d9479961b0aad699cf4ab2f6b5b4d8751dabeaea --head 59b1cd211e49e3bde040d88a5aaa4a5b2a5d6237
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 19 packages
- `emptyFile.tests.cached-prefetch-avoids-fetch`
- `emptyFile.tests.collect-rev`
- `emptyFile.tests.describe-tag`
- `emptyFile.tests.dumb-http-signed-tag`
- `emptyFile.tests.fetchTags`
- `emptyFile.tests.leave-git`
- `emptyFile.tests.prefetch-git-no-add-path`
- `emptyFile.tests.rootDir`
- `emptyFile.tests.simple-tag`
- `emptyFile.tests.simple`
- `emptyFile.tests.sparseCheckoutNonConeMode`
- `emptyFile.tests.sparseCheckout`
- `emptyFile.tests.submodule-deep`
- `emptyFile.tests.submodule-leave-git-deep`
- `emptyFile.tests.submodule-leave-git`
- `emptyFile.tests.submodule-revision-count`
- `emptyFile.tests.submodule-simple`
- `emptyFile.tests.withGitConfig`
- `emptyFile`
