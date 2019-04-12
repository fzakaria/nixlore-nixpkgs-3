From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Fri, 12 Apr 2019 19:36:11 +0000
Message-ID: <59372.c482697233@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-482697233
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue with this occurs when multiple `updateScript`s change the same file.

I would like to create a pool of the `worktrees` and need something that would pair `ThreadPool` with the `WorkTreePool` so that I could handle the thread in `as_completed` but not release the used worktree until a commit is cherry-picked.

Alternately, I could create a worktree per update but that would be unnecessarily wasteful. Though, this method would not require the `updateScript`s to print the modified files – we could just `git commit -A`.
