From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bump ghcjs, ghcjs-boot, ghcjs-shims
Date: Wed, 23 Sep 2015 03:15:07 +0000
Message-ID: <10011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10011
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This built just fine locally. I changed some of the `fetchgit` calls to `fetchFromGitHub` as the latter downloads the source code faster. 

Notice that GHCJS's `master` branch has finally merged all the changes of its `improved-base` branch, which is a backwards incompatible change in some ways, so some downstream packages that haven't yet been made compatible with the new version of `ghcjs-base` may fail to compile now. I will send some more pull-requests tomorrow making some of those upgrades, in particular for whatever is needed to properly build `reflex-dom` and all its dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10011
base-commit: df665ded7e9a5980c6ae51a9df8203706c1150c9
