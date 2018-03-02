From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] release-17.09: update haskell package set to lts-9.21 plus latest versions of stack, cabal2nix, and git-annex
Date: Fri, 02 Mar 2018 09:02:31 +0000
Message-ID: <36204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36204
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update bumps all Stackage packages from lts-9.3 to 9.21. These updates should be save since all those updates preserve the original API.

Furthermore, we update the following Stackage packages to their respective latest version:

- `cabal-install`
- `cabal2nix`
- `distribution-nixpkgs`
- `git-annex`
- `hindent`
- `hledger`
- `hlint`
- `hoogle`
- `hopenssl`
- `language-nix`
- `ShellCheck`
- `stack` (fixes https://github.com/NixOS/nixpkgs/issues/35260)
- `weeder`

These updates will include API changes, but since the list is rather small I think we can deal with any issues that might arise as a consequence of these updates.

Finally, all non-Stackage packages on Hackage are update to their latest version. This update is the riskiest one, because these updates will include API-breaking changes. There is precedent for taking that risk, however. We have done these kind of updates on release branches before and in the past everything has worked out okay.

The current state of these builds can be seen at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates.

Ping: @CMCDragonkai, @bjornfor, @rsoeldner

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36204
base-commit: f36b70112d3dc58f77c922473467e57f784bce7c
