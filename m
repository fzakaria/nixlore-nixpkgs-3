From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.types: fix loaOf behavior of long lists and many merges
Date: Sat, 24 Mar 2018 16:54:04 +0000
Message-ID: <37734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37734
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Assigning a list of 10 or more elements to an option having the type `loaOf a` produces a configuration value that is not honoring the order of the original list. This commit fixes this and a related issue arising when 10 or more lists are merged into this type of option.

###### Things done

Works for me™

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37734
base-commit: ea145b68a019f6fff89e772e9a6c5f0584acc02c
