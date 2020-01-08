From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dodgy: init at 0.2.1
Date: Wed, 08 Jan 2020 16:26:52 +0000
Message-ID: <77255.c572147746@nixpkgs.nixlore.dev>
In-Reply-To: <77255@nixpkgs.nixlore.dev>
References: <77255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77255#issuecomment-572147746
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all suggestions have been applied:

```
kamado:~/Documents/nixpkgs$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 7 (delta 3), reused 5 (delta 3), pack-reused 0
Unpacking objects: 100% (7/7), done.
From https://github.com/NixOS/nixpkgs
   9314327deef..dfd115a1169  master     -> refs/nix-review/0
$ git worktree add /home/kamado/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b/nixpkgs dfd115a116913a6ca9c2058856029c754833073b
Preparing worktree (detached HEAD dfd115a1169)
Updating files: 100% (20699/20699), done.
HEAD is now at dfd115a1169 swiftclient: add setuptools
$ nix-env -f /home/kamado/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 2c5c0029d1702ddfaef9829bd58929618e57667b
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/kamado/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b/build.nix
[1 built, 0.0 MiB DL]
2 package were built:
dodgy python38Packages.dodgy

$ nix-shell /home/kamado/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b/shell.nix
innovation

[nix-shell:~/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b]$ dodgy 
Unable to read '/home/kamado/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b/nixpkgs/pkgs/tools/archivers/zip/natspec-gentoo.patch.bz2': 'utf-8' codec can't decode byte 0xd4 in position 10: invalid continuation byte
Unable to read '/home/kamado/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b/nixpkgs/pkgs/tools/X11/xbindkeys-config/xbindkeys-config-patch1.patch': 'utf-8' codec can't decode byte 0xe9 in position 312: invalid continuation byte
Unable to read '/home/kamado/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b/nixpkgs/pkgs/games/rili/moderinze_cpp.patch': 'utf-8' codec can't decode byte 0xe9 in position 3689: invalid continuation byte
{
  "warnings": [
    {
      "path": "nixpkgs/pkgs/servers/mail/mailman/settings.py",
      "line": 43,
      "code": "secret",
      "message": "Possible hardcoded secret key"
    }
  ]
}

[nix-shell:~/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b]$ dodgy --help
usage: dodgy [-h] [--ignore-paths IGNORE_PATH [IGNORE_PATH ...]] [--zero-exit]

A very basic tool to run against your codebase to search for "dodgy" looking
values. It is a series of simple regular expressions designed to detect things
such as accidental SCM diff checkins, or passwords/secret keys hardcoded into
files.

optional arguments:
  -h, --help            show this help message and exit
  --ignore-paths IGNORE_PATH [IGNORE_PATH ...], -i IGNORE_PATH [IGNORE_PATH ...]
                        Paths to ignore
  --zero-exit, -0       Dodgy will exit with a code of 1 if problems are
                        found. This flag ensures that it always returns with 0
                        unless an exception is raised.

[nix-shell:~/.cache/nix-review/rev-2c5c0029d1702ddfaef9829bd58929618e57667b]$ exit
$ git worktree prune
kamado:~/Documents/nixpkgs$ git push --force
Enumerating objects: 17, done.
Counting objects: 100% (17/17), done.
Delta compression using up to 4 threads
Compressing objects: 100% (9/9), done.
Writing objects: 100% (10/10), 1.85 KiB | 1.85 MiB/s, done.
Total 10 (delta 7), reused 0 (delta 0)
remote: Resolving deltas: 100% (7/7), completed with 7 local objects.
To github.com:kamadorueda/nixpkgs.git
 + f4e8dbce456...2c5c0029d17 pythonPackages.dodgy -> pythonPackages.dodgy (forced update)
kamado:~/Documents/nixpkgs$
```
