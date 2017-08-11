From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] enable hydra jobs for packages x86_64-linux does not support
Date: Fri, 11 Aug 2017 23:18:58 +0000
Message-ID: <28174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28174
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Right now, Hydra will only list packages that actually support x86_64-linux. This allows "broken" packages on x86_64-linux to be listed for the purpose of having Darwin-only packages built, available, and listed on Hydra.

This was based on @dezgeg's commits and rebased onto latest staging. I'm not sure how Hydra works in this regard, but hopefully the missing packages will show up in staging as soon as it is merged.

/cc @dezgeg @LnL7 @Ericson2314 

related to #25930
Fixes #25200

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28174
base-commit: 1b89036cdf0f86e3166d85d10d83e81d5e6c6839
