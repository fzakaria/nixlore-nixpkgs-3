From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: PRs with `Assisted-by:` commits are (wrongly) labelled `llm-assisted`
Date: Mon, 14 Dec 2026 09:39:10 +0000
Message-ID: <602126.c7694119445@nixpkgs.nixlore.dev>
In-Reply-To: <602126@nixpkgs.nixlore.dev>
References: <602126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602126#issuecomment-7694119445
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or alternatively, imho the most practical approach: Just change the contribution guidelines to *only* use `Assisted-by` with LLMs/AI and not deterministic automation. After all, the label is the most useful signal we're getting from these trailers, so it seems wrong to dilute that.

Just grepped the git log for master and of the 5640 commits that have one, 28 have `nix-init` and 1 has `tyce-darwin-maintainer-updates (GitHub Actions)`. All others have some kind of LLM. I think it's entirely fine to change the policy accordingly.

Note that the 28 `nix-init` have been added automatically by `nix-init` itself, see https://github.com/nix-community/nix-init/pull/784. The PR also mentions that rewording this trailer is also a possibility.
