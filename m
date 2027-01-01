From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.11] gradient: skip tests broken by libgit2 1.9.8
Date: Fri, 01 Jan 2027 09:52:14 +0000
Message-ID: <610097.r6582543939@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097#pullrequestreview-6582543939
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101095214.4vXaRBj5hNfv-WhL3XBIeU1SsWThY_-6Kdeer4Q2nIk@z>

The PR's base branch is set to `master`, but 4434 commits from the `release-26.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-26.11 HEAD)
  git rebase --onto 8d7adf10bf0789cc5f58ecd511ee9f94334c429a 7bce4063b17c4da6a1d82afbfe25c8d0dad074ba
  git push --force-with-lease
  ```
