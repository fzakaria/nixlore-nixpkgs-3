From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.html5lib: mark inecure
Date: Sat, 02 Jan 2027 00:12:12 +0000
Message-ID: <610364.r6586911661@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364#pullrequestreview-6586911661
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102001212.QdvRYrUoPOVaHUXwEhzV_DUXyof-Y-EeXi_h0NjeKI4@z>

The PR's base branch is set to `staging`, but 249 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 2538553d50f6d6889775b8101524a74026277ed9 fc8db3a4cce4df80620fa6933a93c777dfff63ad
  git push --force-with-lease
  ```
