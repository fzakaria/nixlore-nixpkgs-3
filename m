From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbtools: 0.7.2 -> 1.0.2
Date: Wed, 12 Feb 2020 16:47:38 +0000
Message-ID: <79338.r357615079@nixpkgs.nixlore.dev>
In-Reply-To: <79338@nixpkgs.nixlore.dev>
References: <79338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79338#pullrequestreview-357615079
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please disable python2, or conditionally add the dependencies:
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/b8i46ql65rypgxlw3b4gbn30zsaa3rgz-python2.7-rbtools-1.0.2.drv' failed with exit code 1; last 10 log lines:
  installing
  Executing pipInstallPhase
  /build/RBTools-1.0.2/dist /build/RBTools-1.0.2
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. A future version of pip will drop support for Python 2.7. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./RBTools-1.0.2-py2.py3-none-any.whl
  Requirement already satisfied: texttable in /nix/store/xrw9dhn1hl3a7ik46ck10nlg5pjf3sr5-python2.7-texttable-1.6.2/lib/python2.7/site-packages (from RBTools==1.0.2) (1.6.2)
  Requirement already satisfied: tqdm in /nix/store/mykga16w0yqgmb2q25zyygyr6lwwzl1m-python2.7-tqdm-4.42.1/lib/python2.7/site-packages (from RBTools==1.0.2) (4.42.1)
  Requirement already satisfied: six>=1.8.0 in /nix/store/wn71mqksln59crkmfyz64xj50ycfczhz-python2.7-six-1.14.0/lib/python2.7/site-packages (from RBTools==1.0.2) (1.14.0)
  ERROR: Could not find a version that satisfies the requirement backports.shutil-get-terminal-size; python_version < "3.0" (from RBTools==1.0.2) (from versions: none)
  ERROR: No matching distribution found for backports.shutil-get-terminal-size; python_version < "3.0" (from RBTools==1.0.2)
cannot build derivation '/nix/store/kicg5dlwmg2ncb67gcdmnpzx95c33zgg-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 4 copied (0.4 MiB), 0.1 MiB DL]
error: build of '/nix/store/kicg5dlwmg2ncb67gcdmnpzx95c33zgg-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79338
1 package failed to build:
python27Packages.rbtools

2 package built:
python37Packages.rbtools python38Packages.rbtools
```
