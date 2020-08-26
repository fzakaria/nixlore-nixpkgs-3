From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-browser: init at 7.1.20
Date: Wed, 26 Aug 2020 16:44:32 +0000
Message-ID: <88548.c680995661@nixpkgs.nixlore.dev>
In-Reply-To: <88548@nixpkgs.nixlore.dev>
References: <88548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88548#issuecomment-680995661
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get after rebasing. Maybe it suceeds for me because it isn't sandboxed?

```
[jacereda@imac:~/nixpkgs]$ nix-shell -p nix-review

[nix-shell:~/nixpkgs]$ nixpkgs-review
usage: /nix/store/pfagx59b82ycn0jpxv5rskqj4z11jfy5-nixpkgs-review-2.3.1/bin/nixpkgs-review [-h] {post-result,approve,merge,pr,rev,wip} ...
/nix/store/pfagx59b82ycn0jpxv5rskqj4z11jfy5-nixpkgs-review-2.3.1/bin/nixpkgs-review: error: the following arguments are required: subcommand

[nix-shell:~/nixpkgs]$ nixpkgs-review pr 88548
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/88548/head:refs/nixpkgs-review/1
remote: Enumerating objects: 74, done.        
remote: Counting objects: 100% (74/74), done.        
remote: Compressing objects: 100% (15/15), done.        
remote: Total 103 (delta 65), reused 59 (delta 59), pack-reused 29        
Receiving objects: 100% (103/103), 74.26 KiB | 475.00 KiB/s, done.
Resolving deltas: 100% (69/69), completed with 37 local objects.
From https://github.com/NixOS/nixpkgs
   13209156c19..1d8caa0db05  master               -> refs/nixpkgs-review/0
 + a7574c56689...0469b699068 refs/pull/88548/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/jacereda/.cache/nixpkgs-review/pr-88548-1/nixpkgs 1d8caa0db058c3ac5ad55db7bc353a56110a88f0
Preparing worktree (detached HEAD 1d8caa0db05)
Updating files: 100% (22570/22570), done.
HEAD is now at 1d8caa0db05 gerrit: 3.2.2 -> 3.2.3 (#96304)
$ nix-env -f /home/jacereda/.cache/nixpkgs-review/pr-88548-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 0469b699068be6e2d74e1ac882245cc631995028
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/jacereda/.cache/nixpkgs-review/pr-88548-1/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
code-browser-qt (init at 7.1.20) code-browser-gtk (init at 7.1.20)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jacereda/.cache/nixpkgs-review/pr-88548-1/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
https://github.com/NixOS/nixpkgs/pull/88548
2 packages built:
code-browser-gtk code-browser-qt

$ nix-shell /home/jacereda/.cache/nixpkgs-review/pr-88548-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-88548-1]$ 

```
