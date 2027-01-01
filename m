From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: retry interrupted response body reads
Date: Fri, 01 Jan 2027 23:19:47 +0000
Message-ID: <610349.r6586669367@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349#pullrequestreview-6586669367
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101231947.392iE-UCyYBZ1ZFEkDkDL3tQQ_CkLG0d8hPTHIdfQOg@z>

Changes requested.

The PR's base branch is set to `make-disk-image/no-nix-store`, but at least 10000 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `make-disk-image/no-nix-store` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/make-disk-image/no-nix-store HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 6d69171610869050b8c1daa07ec2446a5c897c19 90bcaa42a1cc933e758b20f3d6b1cfa24dd94b5f
  git push --force-with-lease
  ```
