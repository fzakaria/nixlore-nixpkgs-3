From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Tue, 31 Jul 2018 10:05:00 +0000
Message-ID: <44239.c409167345@nixpkgs.nixlore.dev>
In-Reply-To: <44239@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#issuecomment-409167345
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two final things to do. Sorry that I didn't think of these earlier:
- The expression for `pre-commit` should be moved to `pkgs/applications/version-management/git-and-tools/pre-commit/default.nix` and called from `pkgs/applications/version-management/git-and-tools/default.nix`.
- All three newly packaged Python modules seem not ship their testsuite in the PyPI tarball. Please add something like this to their expressions:
```
# Tests not included in PyPI tarball
doCheck = false;
```
Anyway, thanks a lot for your work!
