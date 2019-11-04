From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-review is broken on master
Date: Mon, 04 Nov 2019 01:27:02 +0000
Message-ID: <72754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72754
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to evaluate due to bug

```
[17:22:13] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-review  pr 67399
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/67399/head:refs/nix-review/1
$ git worktree add /home/jon/.cache/nix-review/pr-67399-1/nixpkgs f3977504165d24f946ed1ad8fdc6b2bf8229e5c0
Preparing worktree (detached HEAD f3977504165)
HEAD is now at f3977504165 Merge pull request #72440 from marsam/update-timescaledb
$ git merge --no-commit 83a03193c77b38495b3538bf952fd8b70d116c11
Automatic merge went well; stopped before committing as requested
error: value is a function while a set was expected
https://github.com/NixOS/nixpkgs/pull/67399 failed to build
$ git worktree prune
```

**To Reproduce**
`$ nix-review  pr 67399`

**Expected behavior**
does a nix-review

**Additional context**
Add any other context about the problem here.

**Metadata**
```
[17:26:31] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.5, NixOS, 20.03pre196725.94500c93dc2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(jon): `"home-manager, nixos-20.03pre199897.471869c9185"`
 - channels(root): `"nixos-20.03pre196725.94500c93dc2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72754
