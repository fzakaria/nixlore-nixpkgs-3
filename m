From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] RFC: drop nodejs-4_x and packages
Date: Sat, 29 Oct 2016 09:26:23 +0000
Message-ID: <19966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19966
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently we are still maintaining versions `0.10`, `4_x` and `6_x`. Since October `6_x` is the active LTS release. I see no good reason to keep maintaining 4.x (See [LTS Schedule](https://github.com/nodejs/LTS)). As for `0.10` that might be of use for some legacy projects I suppose.

What are your thoughts on this @svanderburg and @LnL7 ?

I also need some help with this PR. I think `pkgs/development/node-packages/*` needs some work. The `generate` script was still referring to non-existing v5 packages and the v0.10 refers to v4 composition files. The generation for 6.x is missing entirely.

Can you help me out with that @svanderburg ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19966
base-commit: fa4167c0a13cbe0d97b9c88d91b86845a8c4e740
