From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fstrim: disable by default in containers
Date: Tue, 25 Aug 2026 20:55:33 +0000
Message-ID: <556531.r5024069361@nixpkgs.nixlore.dev>
In-Reply-To: <556531@nixpkgs.nixlore.dev>
References: <556531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556531#pullrequestreview-5024069361
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260825205533.F1bgA6u-BESpPuT7tLLgJuPkrjVGu_AxDQmFRv5KhMM@z>

The PR's base branch is set to `staging-next`, but 100 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 2a98f9e1f62fb6ae066f3d92da5a58ce34d6f2c4 b1ea5f8c1fe060dae66231377273269f3a1efb85
  git push --force-with-lease
  ```
