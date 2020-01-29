From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-review: xml.etree.ElementTree.ParseError: no element found: line 81451, column 0
Date: Wed, 29 Jan 2020 21:57:31 +0000
Message-ID: <78785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78785
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nix-review` doesn't seem to run for some reason.

**To Reproduce**
cd nixpkgs
nix-review pr 78784
```
$ nix-review pr 78784
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/78784/head:refs/nixpkgs-review/1
Depuis https://github.com/NixOS/nixpkgs
 + 6e34d1453b0...6bd06d96b18 refs/pull/78784/head -> refs/nixpkgs-review/1  (mise à jour forcée)
$ git worktree add /home/bbigras2/.cache/nixpkgs-review/pr-78784/nixpkgs 274d02e4776d0b8b1884b57e7e6454223a9abb13
Préparation de l'arbre de travail (HEAD détachée 274d02e4776)
Mise à jour des fichiers: 100% (20861/20861), fait.
HEAD est maintenant à 274d02e4776 vimPlugins.vim-prosession: init at 2019-11-01
$ nix-env -f /home/bbigras2/.cache/nixpkgs-review/pr-78784/nixpkgs -qaP --xml --out-path --show-trace
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/c0h5vgxmzqij44gndw6s46q7gmwmchbd-nixpkgs-review-2.1.1/bin/.nix-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/c0h5vgxmzqij44gndw6s46q7gmwmchbd-nixpkgs-review-2.1.1/lib/python3.7/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/c0h5vgxmzqij44gndw6s46q7gmwmchbd-nixpkgs-review-2.1.1/lib/python3.7/site-packages/nixpkgs_review/cli/__init__.py", line 155, in main
    args.func(args)
  File "/nix/store/c0h5vgxmzqij44gndw6s46q7gmwmchbd-nixpkgs-review-2.1.1/lib/python3.7/site-packages/nixpkgs_review/cli/pr.py", line 54, in pr_command
    contexts.append((pr, review.build_pr(pr)))
  File "/nix/store/c0h5vgxmzqij44gndw6s46q7gmwmchbd-nixpkgs-review-2.1.1/lib/python3.7/site-packages/nixpkgs_review/review.py", line 131, in build_pr
    return self.build_commit(base_rev, pr_rev)
  File "/nix/store/c0h5vgxmzqij44gndw6s46q7gmwmchbd-nixpkgs-review-2.1.1/lib/python3.7/site-packages/nixpkgs_review/review.py", line 82, in build_commit
    base_packages = list_packages(str(self.worktree_dir()))
  File "/nix/store/c0h5vgxmzqij44gndw6s46q7gmwmchbd-nixpkgs-review-2.1.1/lib/python3.7/site-packages/nixpkgs_review/review.py", line 168, in list_packages
    for (event, elem) in context:
  File "/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/lib/python3.7/xml/etree/ElementTree.py", line 1228, in iterator
    root = pullparser._close_and_return_root()
  File "/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/lib/python3.7/xml/etree/ElementTree.py", line 1275, in _close_and_return_root
    root = self._parser.close()
xml.etree.ElementTree.ParseError: no element found: line 81451, column 0
```
**Expected behavior**

**Screenshots**

**Additional context**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.97, NixOS, 20.03pre210233.d1ba7dae91d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre210639.e59dcf8ccec, nixos-hardware"`
 - channels(bbigras2): `"home-manager, nixos-19.09-19.09.1776.b926503738c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78785
