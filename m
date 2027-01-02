From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparse: 0.6.5-rc1-unstable-2025-12-18 -> 0.6.5-rc1-unstable-2026-12-29
Date: Sat, 02 Jan 2027 06:25:10 +0000
Message-ID: <610448.c8300773638@nixpkgs.nixlore.dev>
In-Reply-To: <610448@nixpkgs.nixlore.dev>
References: <610448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610448#issuecomment-8300773638
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs-review pr 610448
no oauth token found for github.com

================================================================================
PR #610448: sparse: 0.6.5-rc1-unstable-2025-12-18 -> 0.6.5-rc1-unstable-2026-12-29
================================================================================
Author: ethorsoe
Branch: ethorsoe:sparse-update -> NixOS:master
State: open

Description:
----------------------------------------

  This fixes the build in nixos-unstable.                                                                             
                                                                                                                      
  ## Things done                                                                                                      
                                                                                                                      
  [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md                                                


... (truncated)
----------------------------------------

Files changed (1 files):
  - pkgs/by-name/sp/sparse/package.nix
================================================================================

No GitHub token provided via GITHUB_TOKEN variable.
Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs 388288e0a54e635b5674bc4a0a4c316fcb864ff4:refs/nixpkgs-review/0
remote: Enumerating objects: 10, done.
remote: Counting objects: 100% (10/10), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 4 (delta 3), reused 0 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (4/4), 1.03 KiB | 1.03 MiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 08997c449ba2...388288e0a54e 388288e0a54e635b5674bc4a0a4c316fcb864ff4 -> refs/nixpkgs-review/0  (forced update)
$ git worktree prune
$ git worktree add /home/ethorsoe/.cache/nixpkgs-review/pr-610448/nixpkgs da658f17fadd5c23f057c05236fee05251fa1c1b
Preparing worktree (detached HEAD da658f17fadd)
Updating files: 100% (56782/56782), done.
HEAD is now at da658f17fadd phpstan: 2.4.0 -> 2.4.1 (#610399)
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 3 --max-memory-size 3931 --no-instantiate --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/ethorsoe/.cache/nixpkgs-review/pr-610448/nixpkgs nixpkgs-overlays=/tmp/tmpuy60nz7f' --no-allow-import-from-derivation --expr 'import /nix/store/19072gx6s3jdp8j3g4l1dbzhyzkzkspj-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
$ git checkout 388288e0a54e635b5674bc4a0a4c316fcb864ff4
Previous HEAD position was da658f17fadd phpstan: 2.4.0 -> 2.4.1 (#610399)
HEAD is now at 388288e0a54e Merge e079c88fbf1795c4d667cd7828be9548260f1b01 into da658f17fadd5c23f057c05236fee05251fa1c1b
$ nix-eval-jobs --workers 3 --max-memory-size 3931 --no-instantiate --meta --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/ethorsoe/.cache/nixpkgs-review/pr-610448/nixpkgs nixpkgs-overlays=/tmp/tmpuy60nz7f' --no-allow-import-from-derivation --expr 'import /nix/store/19072gx6s3jdp8j3g4l1dbzhyzkzkspj-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
--------- Impacted packages on 'x86_64-linux' ---------
2 packages updated:
mmc-utils sparse (0.6.5-rc1-unstable-2025-12-18 → 0.6.5-rc1-unstable-2026-12-29)

$ nix-eval-jobs --workers 3 --max-memory-size 3931 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/ethorsoe/.cache/nixpkgs-review/pr-610448/nixpkgs nixpkgs-overlays=/tmp/tmpuy60nz7f' --no-allow-import-from-derivation --expr '(import /nix/store/19072gx6s3jdp8j3g4l1dbzhyzkzkspj-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmp_72w3aji; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'
$ nix build --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/ethorsoe/.cache/nixpkgs-review/pr-610448/nixpkgs nixpkgs-overlays=/tmp/tmpuy60nz7f' --no-allow-import-from-derivation --no-link --keep-going --stdin --option build-use-sandbox relaxed
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/610448
--------- Report for 'x86_64-linux' ---------
2 packages built:
sparse mmc-utils

Logs can be found under:
/home/ethorsoe/.cache/nixpkgs-review/pr-610448/logs
```
