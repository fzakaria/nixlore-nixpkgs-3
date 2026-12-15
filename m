From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jedi: 0.20.1 -> 0.20.2
Date: Tue, 15 Dec 2026 01:46:18 +0000
Message-ID: <602600.r6342895593@nixpkgs.nixlore.dev>
In-Reply-To: <602600@nixpkgs.nixlore.dev>
References: <602600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602600#pullrequestreview-6342895593
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215014618.PMAXZQ1k1vInyAu74SqiEVyRcsAbBqqzemQEUpX3eg0@z>

The PR's base branch is set to `staging`, but 2 commits from the `staging-next` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto 28796426371d1312836d8221a67627b4f91b01c5 564cb27a97196dc6e7a8105c1181cfdd4a60e94e
  git push --force-with-lease
  ```
