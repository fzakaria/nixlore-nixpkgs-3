From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 21 Sep 2018 14:59:52 +0000
Message-ID: <45950.c423562876@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-423562876
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be all new failures when compared to job 1478835:

### Remaining failures
- [x] [`gnucash`](https://hydra.nixos.org/build/81615471/log) deprecrated-declaration from glib, but the regular fix doeesn't work
- [x] [`gxneur`](https://hydra.nixos.org/build/81606559/log) glib deprecated usage, has patch upstream, but it's not packaged properly yet.
- [x] [`purple-facebook`](https://hydra.nixos.org/build/81611292/log) looks like some python version mismatch?
- [x] [`mikutter`](https://hydra.nixos.org/build/81608564/log) ruby fails on some gtk2 stuff
- [x] [`hardinfo`](https://hydra.nixos.org/build/81613583/log)  fails on some libsoup thing
- [x] [`haskellPackages.gi-soup`](https://hydra.nixos.org/build/81612877/nixlog/1) complains about some libsoup thing too
- [x] `tarball` fails on the ad-hoc update commit it seems

### Not reproducable:
These builds locally for me:
- `erlang`
- `neko`
- `ponyc`
- `julia_10`

### Transient test failures?
- `sage`, looks like transient test failures, but not sure.
- `python3Packages.nilearn` looking at trunk the same test failure happens there sometimes too


The rest looks like transient problems, like eg. `can't allocate more memory` when building `cntk`.
