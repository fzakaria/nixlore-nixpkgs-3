From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] bash: disable CoreFoundation in bundled gettext on darwin
Date: Sat, 02 Jan 2027 14:10:46 +0000
Message-ID: <610635.r6590447554@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635#pullrequestreview-6590447554
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102141046.1-wvGF-8XmjU18JweDB1xIfTsT8BdSMEwdKGN_jU8Hg@z>

The PR's base branch is set to `staging-26.11`, but at least 10000 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.11 HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 8d7adf10bf0789cc5f58ecd511ee9f94334c429a aebfd3d77652ca0ca755386df19eff67f9d57477
  git push --force-with-lease
  ```
