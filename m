From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/string: added parseDomain and parseEmail
Date: Tue, 25 Jul 2017 21:13:44 +0000
Message-ID: <27648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27648
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds two functions to `lib.strings`: `parseDomain` and `parseEmail`, which parse domains and emails under RFC 1035 and RFC 5322 respectively (the email parser accepts a superset of what is allowed under RFC 5322, but the domain parser should be tight).

I found myself in need of functions to parse domains and emails, so I thought I would upstream what I wrote.

###### Things done

- Tested on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Definition has associated documentation.
- [x] Implemented unit tests in `lib/tests/misc.nix`.
- [x] Successfully ran `nix-build lib/tests/release.nix`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27648
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
