From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: fix missing sidebar icons on macOS
Date: Sat, 11 Jul 2026 03:41:25 +0000
Message-ID: <514651.r4676373870@nixpkgs.nixlore.dev>
In-Reply-To: <514651@nixpkgs.nixlore.dev>
References: <514651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514651#pullrequestreview-4676373870
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260711034125.d3bLB-h3C7lF55z_h-Omw3aGbdgQsRZl_pURLZ6Lmi0@z>

The PR's base branch is set to `staging`, but 32 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto ffc7f8ce9989e145e99573efbe684969646c4963 e2e386909da660cb0c25a38f152dea6e52ae0cf7
  git push --force-with-lease
  ```
