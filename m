From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.django-modern-rest: init at 0.18.0
Date: Tue, 06 Oct 2026 19:27:30 +0000
Message-ID: <503348.r5433583612@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348#pullrequestreview-5433583612
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006192730.JZv5yDtiabA4G7eGqwSXAZTcOBqbHD_BFmifSoiHlvM@z>

The PR's base branch is set to `staging`, but 186 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 23c23af477fb49a96dd3dc3db5fa1016e64ca7a5 42b6c9dcfc912918101d29cd6d327d780aa008a7
  git push --force-with-lease
  ```
