From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add missing Cocoa framework for stack cabal package on osx.
Date: Mon, 19 Oct 2015 03:07:36 +0000
Message-ID: <10471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10471
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building stack through nix with the latest changes to master on OS X Yosemite ends up with stack not being able to link its binary due to the Cocoa framework not being found by the linker.

For OS X add this as an explicit dependency, for non OS X stack builds as normal.

If there is a better way of doing this in the nix language let me know. New to nix the language so I may have gone about this wrong but it generates a working stack binary on OS X with these changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10471
base-commit: c89f058b4aeab7607936c5c9a2308dca74c0bd25
