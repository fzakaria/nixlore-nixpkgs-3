From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Thu, 25 Apr 2019 11:20:14 +0000
Message-ID: <59372.c486631795@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-486631795
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more questions:

We probably need to use the worktrees for non-commit use case as well, right? Otherwise, the `packages.nix` (for example Vala) could be broken, since `update-source-version` will race.

How would we merge the changes then, though? `git add -A` → `git commit` (versions would be obtained from derivation name before and after the change) → `git cherry-pick --no-commit`? What would happen when there are conflicts git cannot resolve? (I really need to focus on possible failure modes in the current solution as well.)

Or should we still update the files in-tree and try to solve this by locking? How would we know what files to lock? Another attribute listing the locked files in the `updateScript` attrset?

And since I am already considering always using the worktree, we could get the commit feature for free (the merge procedure would only differ by the presence of `--no-commit` flag when cherry-picking). We would have to assume that each `updateScript` only updates a single attribute but we already do that – we only cherry-pick the last commit. Should we then get rid of the explicit commit feature? Do we remove the `--print-changes` from `update-source-version` as well?

Finally, should we reset the worktree after each merge? It would make conflicts always manifest, not only when they occur in different worker threads, which might be preferable.
