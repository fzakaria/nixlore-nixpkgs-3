From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Thu, 09 May 2019 17:48:42 +0000
Message-ID: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the default builder to use utf-8 encoding. Previously,
when LANG and LC_ALL was left unset, glibc would default to “C”. This
is not good in many.

As a result of this, I think we can get rid of a lot of uses of LC_ALL
in Nixpkgs, where utf-8 was needed. These can be found by grepping
for:

  ```(?:LC_ALL|LANG) *= *["']?(?:en_US|C)\.UTF-8["']?```

A lot of times the ones using en_US.UTF-8 also add glibcLocales.

/cc @vaibhavsagar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61202
base-commit: 0f6bda38fe1148d191cf619e69cb47f17cc184cf
