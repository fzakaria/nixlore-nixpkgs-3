From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [nixos-26.11] mitmproxy: 12.3.1 -> 12.3.2
Date: Fri, 18 Dec 2026 21:39:16 +0000
Message-ID: <604396.r6418484179@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396#pullrequestreview-6418484179
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218213916.KfjLJJ86euim9LBQP5HTgltZE1KXckOGWnrEXW1BOwc@z>

Changes requested.

The PR's base branch is set to `staging-next-26.11`, but 86 commits from the `release-26.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next-26.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next-26.11 HEAD) $(git merge-base upstream/release-26.11 HEAD)
  git rebase --onto b84e8f0b7ede030cae7db075335c24292f5c6f3a 66af5fcbfe9e9ee46805410a44ad2db8f2fc3b3b
  git push --force-with-lease
  ```
