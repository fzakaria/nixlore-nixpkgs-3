From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrappers: set gid for write
Date: Mon, 21 Dec 2026 09:42:24 +0000
Message-ID: <605404.r6437885847@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404#pullrequestreview-6437885847
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221094224.d00kJjVbbrwv9wnznbW3rW9OZPj6BlL8MddjTrmdyBo@z>

The PR's base branch is set to `staging-nixos`, but 48 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto f8fba6730c8a35129befa4ba9265006acff54ead a65d1e4dc3c296c0210b441af9fa00ca8af13c1e
  git push --force-with-lease
  ```
