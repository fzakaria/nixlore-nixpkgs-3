From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustc: enable parallel building
Date: Sat, 08 Sep 2018 23:25:02 +0000
Message-ID: <46406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46406
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The upstream issue is closed, all mentions of the issue on NixOS GitHub are old, I rebuilt it several times with this enabled, no issues.

`rustc` is on the critical path to `firefox`, without this `firefox` is always the very last package to be built on my machine when doing a mass rebuild because `rustc` take ages to build on a moderately slow single core.

###### Things done

- [X] Rebuilt >3 times without issues. Good enough for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46406
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
