From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git.tests with `withBreakingChanges = true` and incoming default hash change
Date: Wed, 16 Dec 2026 14:02:44 +0000
Message-ID: <589545.c7773283967@nixpkgs.nixlore.dev>
In-Reply-To: <589545@nixpkgs.nixlore.dev>
References: <589545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589545#issuecomment-7773283967
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro on 5845f98838c9 (current nixpkgs-unstable):

```bash
nix-build \
    --arg overlays '[ (final: prev: {
        git = (
          prev.git.overrideAttrs { 
            version = "2.98.0-rc2";
            src = final.fetchurl {
              url = "https://www.kernel.org/pub/software/scm/git/testing/git-2.98.0.rc2.tar.xz";
              hash = "sha256-3Tpmztkh2h7kqglxTv3RR0nyci28iCtzJ/GFws9aM2A=";
            };
          }).override {
            doInstallCheck = false;
            withBreakingChanges = true;
          };
      }) ]' \
    -A gitMinimal.tests.collect-rev
```

Output:

```
Initialized empty Git repository in /nix/store/j1bdj51wj4llm4651rx3crnbhk0607qa-collect-rev-nix-source-salted-c304ynbyirjv/.git/
fatal: invalid refspec '+refs/tags/2.3.15^{}:refs/tags/2.3.15^{}'
fatal: couldn't find remote ref 9d9dbe6ed05854e03811c361a3380e09183f4f4a
ERROR: `git fetch' failed.
This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
fatal: mismatched algorithms: client sha256; server sha1
```
