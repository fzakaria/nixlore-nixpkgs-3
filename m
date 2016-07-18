From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] travis: remount for larger tmp dir
Date: Mon, 18 Jul 2016 21:10:26 +0000
Message-ID: <17081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17081
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be making a difference in some of [my testing](https://travis-ci.org/NixOS/nixpkgs/jobs/145655354) of Travis building. Basically, we're not getting enough space in the tmp dir, so we can remount it to help out. Currently, [Travis has /run/user to be 100MB](https://travis-ci.org/NixOS/nixpkgs/jobs/144693925), this ups it to 2GB.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17081
base-commit: cb53771d93b989660888855fb31da9ecc2c5803e
