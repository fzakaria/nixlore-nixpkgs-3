From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: allow drm_log
Date: Wed, 16 Dec 2026 13:33:07 +0000
Message-ID: <603195.r6372206636@nixpkgs.nixlore.dev>
In-Reply-To: <603195@nixpkgs.nixlore.dev>
References: <603195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603195#pullrequestreview-6372206636
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216133307.XxpJ7vIxgVq59iP_HY10YJMfYWoh0ZzRWzZCUVQoXqU@z>

The PR's base branch is set to `staging-nixos`, but 9 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto fda8e415709baba6e38eb74fe7cca1f47f36ff4a 7fd7a0cce80298cc4499caa744093f94ccd30bee
  git push --force-with-lease
  ```
