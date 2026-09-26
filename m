From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub2: 2.14 -> 2.16
Date: Sat, 26 Sep 2026 15:07:24 +0000
Message-ID: <567181.r5326333803@nixpkgs.nixlore.dev>
In-Reply-To: <567181@nixpkgs.nixlore.dev>
References: <567181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567181#pullrequestreview-5326333803
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260926150724.NSIdPFHe_3Dh3p4ZoQDNJgAJVIHHETbLCvkQk6myosM@z>

The PR's base branch is set to `master`, but 796 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 5f5458dc42bf4391dc5f85e7682decb8c78e8756 2b54e3f6499fb2c0825615f0303a46460be473ad
  git push --force-with-lease
  ```
