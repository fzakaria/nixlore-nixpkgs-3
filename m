From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] substitute: enable strictDeps, structuredAttrs, deprecate, clean up
Date: Mon, 30 Nov 2026 22:43:17 +0000
Message-ID: <593818.c7294218084@nixpkgs.nixlore.dev>
In-Reply-To: <593818@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818#issuecomment-7294218084
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130224317.fW9ngopQ6eMztiEWzFsotoUAOvF3RMjgUn7scEr9Z3g@z>

Now that `substitute` no longer appears in `tree-sitter` the Linux rebuild count has gone down a lot and I'll try to run a `nixpkgs-review` on the rest. We need to be careful though because `substitute` is often used in FOD fetchers, so I'll try to invalidate their hashes and check those manually later. (Edit: actually most of those uses are probably better served by `replaceVars`: https://github.com/NixOS/nixpkgs/pull/595864).

On the Darwin side the rebuild count is still huge, presumably because of `apple-sdk`. I've verified manually that the produced hook doesn't change because of this PR: `nix-build --impure --expr 'let nixpkgs = import ./. { }; in builtins.elemAt nixpkgs.apple-sdk.setupHooks 1'` but it's probably good if someone with a Darwin system can check my work or run a review.
