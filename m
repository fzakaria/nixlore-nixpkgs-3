From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: fix CVE-2025-64524
Date: Sun, 20 Dec 2026 16:34:41 +0000
Message-ID: <604367.r6431289017@nixpkgs.nixlore.dev>
In-Reply-To: <604367@nixpkgs.nixlore.dev>
References: <604367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604367#pullrequestreview-6431289017
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220163441.XA-4eaq7npp7RH5vvhS6xZyELAuk32QfdGGxQpWMQR4@z>

The PR's base branch is set to `staging`, but 139 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto e1ebe76f983683df90498902b4d7292b1450ff96 9dc6544029a50b694cdfc04b4563e7635c73e6c7
  git push --force-with-lease
  ```
