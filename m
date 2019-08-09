From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: Use options `apply` function even if no values are defined
Date: Fri, 09 Aug 2019 23:06:55 +0000
Message-ID: <66407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
This allows `apply` functions to return a valid value if they completely
ignore their argument, which is the case for the option renaming
functions like `mkAliasOptionModule`. Therefore this fixes #63693, meaning the more intrusive fix in #63719 won't be needed

This is a 100% guaranteed backwards compatible change (aka, what succeeded previously will continue to succeed) and doesn't increase the module API surface

Ping @nbp @Profpatsch @j-piecuch @rycee 

###### Things done

- [x] Ran `lib/tests/modules.sh` successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66407
base-commit: df5323467efc5aa07207f2cd32937a8189ec9477
