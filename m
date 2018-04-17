From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onestepback: init at 0.98
Date: Tue, 17 Apr 2018 14:07:39 +0000
Message-ID: <38883.c382005618@nixpkgs.nixlore.dev>
In-Reply-To: <38883@nixpkgs.nixlore.dev>
References: <38883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38883#issuecomment-382005618
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did it change something?

I still have

```
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/38883/head:refs/nix-review/1
$ git worktree add ./.review/pr-38883 0ebf6adcf79c25055244cddef671b5574b4dd2bc
Preparing ./.review/pr-38883 (identifier pr-38883)
Checking out files: 100% (15302/15302), done.
HEAD is now at 0ebf6adcf79 pythonPackages.scapy: remove name attribute (#39058)
$ git merge --no-commit 9bced6118441ea446b64f2b322924a1bd39ff38e
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
Building in /tmp/nox-review-cfp0c9xr: onestepback
$ nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true -p onestepback
these derivations will be built:
  /nix/store/nbl1zvv22ggab1yf8kwprs9azjpc0ka7-onestepback-0.98.drv
building '/nix/store/nbl1zvv22ggab1yf8kwprs9azjpc0ka7-onestepback-0.98.drv'...
trying https://dl.opendesktop.org/api/files/downloadfile/id/1522066344/s/b381cbeaf0131533ec57e0ce25c29953/t/1523827192/u/368730/OneStepBack-v0.98.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   248  100   248    0     0   1221      0 --:--:-- --:--:-- --:--:--  8000
100  350k    0  350k    0     0   313k      0 --:--:--  0:00:01 --:--:--  313k
Archive:  /build/file
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/file or
        /build/file.zip, and cannot find /build/file.ZIP, period.
builder for '/nix/store/nbl1zvv22ggab1yf8kwprs9azjpc0ka7-onestepback-0.98.drv' failed with exit code 9
error: build of '/nix/store/nbl1zvv22ggab1yf8kwprs9azjpc0ka7-onestepback-0.98.drv' failed
The invocation of 'nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true -p onestepback' failed
Your NIX_PATH still points to the merged pull requests, so you can make attempts to fix it and rerun the command above
```
