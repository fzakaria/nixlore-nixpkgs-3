From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added fetchRepoProject
Date: Thu, 23 Mar 2017 04:40:58 +0000
Message-ID: <24239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24239
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created a "fetchGitRepo" to fetch source repositories managed by Google's `git-repo`

One problem is fetching clone.bundle 's fails due to python's urllib not being able to parse the result given by repo's call to `git config --get-regexp url.*.insteadof`, but this behaviour doesn't manifest when calling it from a normal shell, even in nixos.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24239
base-commit: 306f2c65fe06fe6a8538b8056b7455ade882c044
