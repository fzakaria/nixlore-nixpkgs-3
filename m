From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intero-nix-shim: fix runtime dependencies
Date: Sun, 07 May 2017 00:30:36 +0000
Message-ID: <25571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25571
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@shlevy, in the initial PR, #24853, I forgot to include this part: https://github.com/michalrus/intero-nix-shim/blob/72677fb3a9f475f7f53715b18dc251ed83026410/default.nix#L13-L17

Partly due to “copying code” (having similar `default.nix` in both repos) and forgetting to retest it, but that’s no excuse, I’m terribly sorry! :crying_cat_face: 

Do you think you could backport this to 17.03 as well? Without those two links, the version there is useless.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25571
base-commit: 1e1ef8e82d42e26f116cd39e69048477ea2ffbd7
