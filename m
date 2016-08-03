From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github PRs: utilize nixpkgs-lint
Date: Wed, 03 Aug 2016 19:03:38 +0000
Message-ID: <11265.c237338316@nixpkgs.nixlore.dev>
In-Reply-To: <11265@nixpkgs.nixlore.dev>
References: <11265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11265#issuecomment-237338316
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to my suggestion on #17458 to only check modified packages. The nixpkgs-lint script needs a package name, so we just need a way to determine which packages have been modified by a commit. This could be done by getting the paths of Nix expressions for modified packages from `git diff --numstat HEAD~1 | grep -o 'pkgs/.*\.nix'`, extracting the package name from the files by capturing it with `name = "(.+)";`, then passing the name to nixpkgs-lint with the --package option.

Only two issues: commits in branches other than master, which would require finding that branch and doing a `git checkout` first, and files that contain lines matching `name = "(.+)";` where the capture isn't actually a package name, if these exist.

Adding this to travis-nox-review-pr.sh might work:

``` sh
for line in "$(git diff --numstat HEAD~1 | grep -o 'pkgs/.*\.nix')"
do
    nix-shell --packages nixpkgs-lint --run "nixpkgs-lint -f $TRAVIS_BUILD_DIR -p $(grep -o 'name = ".*";' $line | tail -c +9 | head -c -2)"
done
```
