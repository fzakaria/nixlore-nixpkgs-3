From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetch*: print a trace warning about md5 deprecation
Date: Fri, 07 Oct 2016 18:08:32 +0000
Message-ID: <19334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19334
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The issue #4491 seeks to avoid usage of MD5 as a checksum inside NixPkgs.

This change adds a warning to all `fetch*` functions currently capable of processing md5.

In the process, I found `fetchfile` that was unable to handle SHA-256. This is now fixed.
###### Things done
- Tested `test-eval-release.sh` — seems fine.
- A random package (for the record: `libnfnetlink`) affected by the warnings prints a warning but doesn't get a new hash (as intended), i.e. gets fetched from the binary cache.
###### # PR status

This is a small patch that has global and (intentionally) annoying effects.

I think it is fine (given nobody currently objects to removal of MD5 use from NixPkgs), and I intend to merge it myself next week. If there are some suggestions or objections, I will delay the merge (or fix small things before merging)

Cc @domenkozar as the MD5-removal leader

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19334
base-commit: 1dcfa0df6a7d5ec1755fc209cc567f6b0b4be512
