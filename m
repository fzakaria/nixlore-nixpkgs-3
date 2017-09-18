From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_travis-ci:_don=E2=80=99t_merge_prs?=
Date: Mon, 18 Sep 2017 18:08:46 +0000
Message-ID: <29506.c330308699@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506#issuecomment-330308699
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### From the ML:

> Often it won't be able to finish in time, thus failing, causing the contributor to think they might have done something wrong.

We could prevent this by running something like the following:
```bash
timeout 45m ./maintainers/scripts/travis-nox-review-pr.sh $TARGETS \
  || if [[ $? -eq 124 ]]; then (>&2 echo "Timeout"); fi
```

But a drawback would be that this could produce successful (green) CI builds that might fail after the timeout (except there's a special exit code that we could use).

### Regarding the PR:

Imho this might make it more complicated for new contributors to submit PRs and is prone to human error.

Another solution could be to extract the changes of a PR (i.e. the changes/commits show by GitHub) and cherry-pick them onto `channels/nixpkgs-unstable`. We could e.g. get these changes by specifying the following range: `^origin/master HEAD` (commits reachable from `HEAD` without the ones reachable from `origin/master`, where HEAD is the most recent commit of that PR and `origin` points to this repository). That should improve the build-time and reduce timeouts since most/all dependencies should be available from the binary cache but compared to the approach from @matthewbauer this has the disadvantage that the author of an PR doesn't have a direct control over the HEAD of the CI build (i.e. the CI build will fail when `channels/nixpkgs-unstable` is currently failing). Additionally this will obviously fail when the commits can't be applied onto `channels/nixpkgs-unstable` which will cause problems when `channels/nixpkgs-unstable` lags behind (and I just noticed that it's currently 11 days behind which is too much imho...). We could try to improve this by using something like `origin/master@{yesterday}` instead.

Could this improve things or is it a bad idea?
