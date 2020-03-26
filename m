From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "fetchzip, fetchgit: cleanup handling of optional features and whitespace"
Date: Thu, 26 Mar 2020 04:36:52 +0000
Message-ID: <83408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83408
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#79581

I merged this ~25 minutes ago, and while most packages appear to be fetching just fine, I see it caused a regression in https://github.com/NixOS/nixpkgs/pull/83377.  Since this was supposed to be a no-op whitespace/option cleanup and is clearly not, I'm reverting it until further testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83408
base-commit: a0c0ae3af02b21ce07bafa2cc028d5bdcafc8c6c
