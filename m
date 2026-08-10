From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Mention more shell functions in `stdenv`
Date: Mon, 10 Aug 2026 06:36:35 +0000
Message-ID: <543787.r4894227024@nixpkgs.nixlore.dev>
In-Reply-To: <543787@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#pullrequestreview-4894227024
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260810063635.R7vfGgwtDEVxkgTb8kPwweLNpu34xX_NsP5-hI4q5D0@z>

The PR's base branch is set to `master`, but 361 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto b5ffa231e5c16d8f265b3d0078636bad9ee83dd2 d0ece03616741c4594d1892b27cc11cfee879418
  git push --force-with-lease
  ```
