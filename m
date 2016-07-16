From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request for packaging: spellcheck
Date: Sat, 16 Jul 2016 11:07:35 +0000
Message-ID: <17006.c233125399@nixpkgs.nixlore.dev>
In-Reply-To: <17006@nixpkgs.nixlore.dev>
References: <17006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17006#issuecomment-233125399
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon: Hm, weird. Local search finds it (nixpkgs.git at fe17c7a00213dae76cb607dfd063b9e9d7aeb5df):

```
$ git grep shellcheck
pkgs/build-support/fetchgit/nix-prefetch-git:        # shellcheck disable=SC2064
pkgs/build-support/fetchgit/nix-prefetch-git:        # shellcheck disable=SC2064
pkgs/development/haskell-modules/hackage-packages.nix:       homepage = "http://www.shellcheck.net/";
pkgs/top-level/all-packages.nix:  shellcheck = self.haskellPackages.ShellCheck;
```

@peti: Good! I didn't see it because the above search doesn't match on release-16.03 (there is no lower-case "shellcheck" attribute in all-packages.nix).
