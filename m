From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Refactor command-not-found
Date: Sun, 16 Apr 2017 23:57:07 +0000
Message-ID: <24962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24962
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
as of right now command-not-found is not working because programs.sqlite is not populated inside the channels. I took this as a chance to customize the current command-not-found module.
With `programs.command-not-found.enable` the feature can be disabled if unneeded.

With `programs.command-not-found.dbPath` the path to the db can be specified explicitly in case no channels are in use.

###### Things done

- [x] Tested all options
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24962
base-commit: e9f1d8693a666af293d690fabe561eea29c748a1
