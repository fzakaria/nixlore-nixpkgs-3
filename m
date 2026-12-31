From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libultrahdr: 1.4.0 -> 2.0.2
Date: Thu, 31 Dec 2026 08:20:46 +0000
Message-ID: <586747.r6572000816@nixpkgs.nixlore.dev>
In-Reply-To: <586747@nixpkgs.nixlore.dev>
References: <586747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586747#pullrequestreview-6572000816
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231082046.O7Ibz5atvM4FEdK-8T45HtOeeb_RUPA-KkJsUl8N-i0@z>

The PR's base branch is set to `staging`, but 36 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto e61c8c574e1615115e0cbe799afceb9fec7f468b d2764391f6c6c829faded73d4246a7296b9e09f3
  git push --force-with-lease
  ```
