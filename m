From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove useless dont_clobber_environment.patch for Godot
Date: Sat, 19 Oct 2019 12:54:14 +0000
Message-ID: <66349.c544140709@nixpkgs.nixlore.dev>
In-Reply-To: <66349@nixpkgs.nixlore.dev>
References: <66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66349#issuecomment-544140709
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the patch does fail which is the reason I did this PR. Sorry, I did this 2 months ago, I totally forgot about it:
```
$ patchPhase
applying patch /nix/store/apfyhds62va8l0ddabdrzfhflfvhjk0a-pkg_config_additions.patch
patching file platform/x11/detect.py
Hunk #1 succeeded at 201 with fuzz 2 (offset 26 lines).
Hunk #2 succeeded at 295 with fuzz 2 (offset 26 lines).
applying patch /nix/store/ja5b801bk42vyrdydv92hh6bcg48y5y0-dont_clobber_environment.patch
patching file SConstruct
Hunk #1 FAILED at 63.
1 out of 1 hunk FAILED -- saving rejects to file SConstruct.rej
$ git status
On branch master
Your branch is up to date with 'origin/master'.

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   platform/x11/detect.py

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	SConstruct.orig
	SConstruct.rej
	platform/x11/detect.py.orig

no changes added to commit (use "git add" and/or "git commit -a")
```
