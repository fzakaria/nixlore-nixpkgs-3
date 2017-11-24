From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex does't work if git is not in the path
Date: Fri, 24 Nov 2017 19:16:08 +0000
Message-ID: <32011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32011
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If you have installed git-annex but didn't install git, then git-annex doesn't work correctly:
```
$ git-annex info
git-annex: git: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
```
Even though there is little reason to use git-annex without git, the [git-annex assistant](https://git-annex.branchable.com/assistant/) may be such a use case.
I guess we need to patch the git-annex source to call `${git}/bin/git` instead of `git`, e.g. in [Git/Command/Batch.hs](https://git.kitenet.net/index.cgi/git-annex.git/tree/Git/Command/Batch.hs).

I discovered this while working on #30411.
There, the problem seems to disappear when I add `gitMinimal` to `propagatedBuildInputs`, which I don't understand since this can't magically patch git-annex.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 18.03pre120540.b8f7027360 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`
 - channels(rschuetz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32011
