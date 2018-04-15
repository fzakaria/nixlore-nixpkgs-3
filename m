From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onestepback: init at 0.98
Date: Sun, 15 Apr 2018 19:04:57 +0000
Message-ID: <38883.c381430008@nixpkgs.nixlore.dev>
In-Reply-To: <38883@nixpkgs.nixlore.dev>
References: <38883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38883#issuecomment-381430008
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is something wrong the source package?

```console
$ nix-review pr 38883
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/38883/head:refs/nix-review/1
remote: Counting objects: 10, done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 10 (delta 5), reused 5 (delta 5), pack-reused 1
Unpacking objects: 100% (10/10), done.
From https://github.com/NixOS/nixpkgs
   93955070c8c..00e2a4bde97  master     -> refs/nix-review/0
$ git worktree add ./.review/pr-38883 00e2a4bde9797c97d9e878f97324dce6845d742a
Preparing ./.review/pr-38883 (identifier pr-38883)
Checking out files: 100% (15289/15289), done.
HEAD is now at 00e2a4bde97 Merge pull request #38884 from worldofpeace/up-papirus-icon-theme-newest
$ git merge --no-commit 4c5196d0b03f203b83a5dfb63e5a435f190549e3
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
Building in /tmp/nox-review-vcm5lmjg: onestepback
$ nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true -p onestepback
these derivations will be built:
  /nix/store/n4ikk02yk6c2yi1ahi85ddbyi7ib1k88-onestepback-0.98.drv
building '/nix/store/n4ikk02yk6c2yi1ahi85ddbyi7ib1k88-onestepback-0.98.drv'...
trying https://dl.opendesktop.org/api/files/downloadfile/id/1522066344/s/8e5f7d6451212390f645667618d35f41/t/1523580136/u/368730/OneStepBack-v0.98.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   248  100   248    0     0    918      0 --:--:-- --:--:-- --:--:--   918
100  351k    0  351k    0     0   223k      0 --:--:--  0:00:01 --:--:--  294k
Archive:  /build/file
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/file or
        /build/file.zip, and cannot find /build/file.ZIP, period.
builder for '/nix/store/n4ikk02yk6c2yi1ahi85ddbyi7ib1k88-onestepback-0.98.drv' failed with exit code 9
error: build of '/nix/store/n4ikk02yk6c2yi1ahi85ddbyi7ib1k88-onestepback-0.98.drv' failed
The invocation of 'nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true -p onestepback' failed
```

@GrahamcOfBorg build onestepback
