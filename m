From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix dependent option sets
Date: Thu, 19 Mar 2020 02:58:00 +0000
Message-ID: <82915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82915
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
As I learned from a report from @arcnmx, 15c873b486347e7861c64fb0b5a7852be9fc82e4 from https://github.com/NixOS/nixpkgs/pull/82751 gives infinite recursion for option-dependent configuration with `optionalAttrs`, but only with *nested* option sets. https://github.com/NixOS/nixpkgs/pull/82802 only added tests for the non-nested case, which is why currently all tests still pass.

In this PR I revert the problematic commit and extend @roberth's tests to check for nested options as well, which would fail if the commit wasn't reverted.

###### Things done

- [x] Ran ./modules.sh successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82915
base-commit: eb3e75e78832461c2462b9a5280b8a19cfc5246b
